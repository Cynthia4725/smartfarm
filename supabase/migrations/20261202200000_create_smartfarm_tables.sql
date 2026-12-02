CREATE TABLE public.greenhouses (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    name text NOT NULL,
    location text,
    area_sqm numeric(10, 2) CHECK (area_sqm IS NULL OR area_sqm > 0),
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.devices (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    greenhouse_id uuid NOT NULL,
    name text NOT NULL,
    device_type text NOT NULL CHECK (device_type IN ('sensor', 'actuator')),
    serial_number text UNIQUE,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT devices_id_device_type_unique UNIQUE (id, device_type),
    CONSTRAINT devices_greenhouse_id_fkey
        FOREIGN KEY (greenhouse_id)
        REFERENCES public.greenhouses (id)
        ON DELETE RESTRICT
);

CREATE TABLE public.sensor_logs (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    device_id uuid NOT NULL,
    device_type text NOT NULL DEFAULT 'sensor' CHECK (device_type = 'sensor'),
    value numeric NOT NULL,
    unit text NOT NULL,
    recorded_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT sensor_logs_device_id_device_type_fkey
        FOREIGN KEY (device_id, device_type)
        REFERENCES public.devices (id, device_type)
        ON DELETE CASCADE
);

CREATE TABLE public.actuator_logs (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    device_id uuid NOT NULL,
    device_type text NOT NULL DEFAULT 'actuator' CHECK (device_type = 'actuator'),
    command text NOT NULL,
    requested_value jsonb,
    status text NOT NULL DEFAULT 'pending'
        CHECK (status IN ('pending', 'succeeded', 'failed')),
    recorded_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT actuator_logs_device_id_device_type_fkey
        FOREIGN KEY (device_id, device_type)
        REFERENCES public.devices (id, device_type)
        ON DELETE CASCADE
);

CREATE INDEX devices_greenhouse_id_idx
    ON public.devices (greenhouse_id);

CREATE INDEX sensor_logs_device_recorded_at_idx
    ON public.sensor_logs (device_id, recorded_at DESC);

CREATE INDEX actuator_logs_device_recorded_at_idx
    ON public.actuator_logs (device_id, recorded_at DESC);

ALTER TABLE public.greenhouses ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.devices ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.sensor_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.actuator_logs ENABLE ROW LEVEL SECURITY;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON public.greenhouses, public.devices, public.sensor_logs, public.actuator_logs
    TO authenticated;

CREATE POLICY "Authenticated users can manage greenhouses"
    ON public.greenhouses
    FOR ALL
    TO authenticated
    USING (true)
    WITH CHECK (true);

CREATE POLICY "Authenticated users can manage devices"
    ON public.devices
    FOR ALL
    TO authenticated
    USING (true)
    WITH CHECK (true);

CREATE POLICY "Authenticated users can manage sensor logs"
    ON public.sensor_logs
    FOR ALL
    TO authenticated
    USING (true)
    WITH CHECK (true);

CREATE POLICY "Authenticated users can manage actuator logs"
    ON public.actuator_logs
    FOR ALL
    TO authenticated
    USING (true)
    WITH CHECK (true);
