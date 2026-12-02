Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205471;
	b=SA38EtE0FEYKDUJF5KpPY07w3bzkrgQNluQO68lGCI2fmYP0rHje2/UNliPQlG/g4Zvg
	 jl57Xmtansng8Ps2/XZBJOQl3LhwX4WhSOVAOf0/hhzPMDePvOSmAInObHbdyPBanqFpB
	 e8qxSb/qlCLjX9Lk5kh/uDZNiSZPPqIUtjI4/uW1thSfQqO7CqFL1CiAmUj5ipKJ073WE
	 7oCp6qV/gglUEHwfpIL5uqwLIYqf+QwWhR2X93rWL5MWtp9eZZrV7lky6JnJUdbTonqwi
	 kw9Phj2kewICigBzH+y165+mAB2R27VUR8iCgEH4Ksu/GV9zi1G8oecz+kqqeYXkXFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205471;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=lIu4vd/SVvbN+XsPai/gvm/dVcj4Tu0XOVLlAnnU3jk=;
	b=ZviLKDQMxISM/LvacOL53idETEOu3junXM5FyV6jUe+Rvk++4b8DqUUobmpdj/QYbeuu
	 vKd20SEAH9Znz+nrEJgBFttFiU7uCcsCcxzNbdDMb6aanrMaLqEPUb6qkB3sedhbD7ccA
	 NIc0/yFAr4nMrTbP1NGgRZwV+CboUgQlacz7evkrAiJ5rZJbTLU7swwfC1Kbu9P0em3VZ
	 jQV1cmYjnu++FACEPIzVwj+YxmZ2XBwOqfDnbd50tPOmXOErLdB2yThcnQMMq/EQISN6r
	 tZ+chcKbD1YP/XcGHkDXZcKoNjgOTc+6FbCpUWtcbpgrIMsdKyN/YpjqFyERw3nPugg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aMWCtNYw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.41
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011041.outbound.protection.outlook.com [52.101.57.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74789606A31A
	for <virtio-comment@lists.linux.dev>; Wed,  2 Dec 2026 09:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74789606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aMWCtNYw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YuFHfayLjJbGrSCeFbyJw6iCp5ziujqK4izF1vwBL/5DdXdVaCtBbx8EFmGsmojld7eo+Z2EJPUC3aETMh+TG8iL7iXNU2pUxp/TH+dGT+0Y/nG37/C6/TYRuDWHIXRPYGFbkqMkE94qb96l1jJ3eTv/xJ5Y94XpDv35tXmSJ5DuLl0KuPm5jC9DaW9mi7douVkCkd8sSJGlGphKqbyc5AwckyDhvI+OENFIsg+H0vUL/bbDlQOHQxXQ917kZQ5O/kZjulNiJU1bwqEmH034E/zJwXSHn4iBTQsau69oN9zfzOyfa9xndtOIC2C0keoSz0IpW86Fbczrpp8MpKOi2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lIu4vd/SVvbN+XsPai/gvm/dVcj4Tu0XOVLlAnnU3jk=;
 b=DcwwsG8uZ+bR4JS/wlyU8VZlnTl0ZtL7q3tq9ghaOaNdTakeeS4ophj8wQOMcYyhmZa09tI8JtWKNm5xMJ2md91o2OZgjDwex4NLQs61MXI3YMk/68eORvoKoBcNijurZxcbP6ZPs9NLBF2KfGisGDYpr3VgDn7/jZX0u5hojAFcztdx3z7SaYBs5ESB+gE8ATTyP5vxmmHy8za8YImSRnwT8sp17d5Z97KktiAlmWrPxmao7rCBiXdtyPCHwtTx262Xv73TcFNXcuBp9PPFy7Gvzc/Af5qco/Ql4yQsOyyzwm+rbvq/pgsa1e9uoxjNvso1YwHO/aSZnoHvbbWAdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lIu4vd/SVvbN+XsPai/gvm/dVcj4Tu0XOVLlAnnU3jk=;
 b=aMWCtNYweRsTV9l552+bKwgM3SWvxNHW9wScureQOwFlvOzFGYQLc3OGobCKWg5DF8aljelJe6gNQ5iiKyG62+AzC1J+9Tuajfj5Na3owevoTLj8E1eWeWmF0F+bcqUS4XS4RQGWttkzNh6+3uJHCdAH8WPRdI0NrYtsBzlcgus=
Received: from CH0P220CA0010.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:ef::12)
 by DS4PR12MB9683.namprd12.prod.outlook.com (2603:10b6:8:280::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:57:46 +0000
Received: from DS2PEPF0000710C.namprd05.prod.outlook.com
 (2603:10b6:610:ef:cafe::22) by CH0P220CA0010.outlook.office365.com
 (2603:10b6:610:ef::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Wed, 2
 Dec 2026 09:57:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS2PEPF0000710C.mail.protection.outlook.com (10.167.23.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 09:57:45 +0000
Received: from honglei-remote.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:57:42 -0600
From: Honglei Huang <honghuan@amd.com>
To: <virtio-comment@lists.linux.dev>
CC: Dmitry Osipenko <dmitry.osipenko@collabora.com>, Akihiko Odaki
	<odaki@rsg.ci.i.u-tokyo.ac.jp>, David Airlie <airlied@redhat.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, Gurchetan Singh <gurchetansingh@chromium.org>,
	Chia-I Wu <olvaffe@gmail.com>, "Michael S. Tsirkin" <mst@redhat.com>,
	=?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>, Ray Huang
	<Ray.Huang@amd.com>, Honglei Huang <honghuan@amd.com>
Subject: [RFC PATCH 0/2] virtio-gpu: ROCm capset and read-only blob resources
Date: Wed, 2 Dec 2026 17:57:26 +0800
Message-ID: <20261202095728.1127178-1-honghuan@amd.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710C:EE_|DS4PR12MB9683:EE_
X-MS-Office365-Filtering-Correlation-Id: b4b9f390-c0c7-41c5-3377-08df505ab6f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|10067099003|56012099006|261021121427099003|261026121527099003|261102123227099003|261009223027099003|18002099003|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	jrJDB3yDLL+9WxMOM2Lv0l0LjtICd0ouebdfF+OljdkL1gUDZIzJOz1mU8DYAWA08DTWSzclz8uFA1JQGvYU0u9w1B/g1UKaLc2JYvwKYpNDdvcPAdVaNgyWJy95J0sf98afvxHvlA+7oUdZeVQFfkPk5AW24Vs0XBhnj+Op9u/89WI6v/pqw+Y1PDPPxKbsT7pG+1mC2Yh3LOnffiKtZWh/2udm+Daym26bn2f3/wIK7ZzHvLvm6bn5AzpL5BmsgZq9gl9tCRyAuN6vSrwVPLThAZYNISa6A+k6n9zqsYDgDynyT1qPzXwrL/U5g/4FLXDMPynaS+9+YSf4KNWHH5RR4+LsB+F21kbxR7jpvN8/+li6sZjqJRQzcUKCYqNER9ZvzBM/vKlY7Oa1DijGnbl8oMqgoxoLBVsrxCbid59jYo3CxxYylrG8BzNLAker3I7lb/UfXNuwSRusHT8fCjrEqNTykfR0xbdSpwoeMqPoauBtqVLe2vzS7p5T2gwBrm7dT6CgwmkPlkdRV2oof4gcWJcjZzCJwwG+NI41ja0J6ed5UXDiVo5pGj/a8zBLsB726iLdTqQ8iSYCNtd82bTHH4Y06ozGcMVfFExGW4vq45IZd6RhBn15QCs+QrRFAHq39VSZz6CIqnUtTKocSw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	D+NwulBDTbuzf6vaK9nUJRdmscZF4Kr+1OqzpuuCvHdYeMPoBWBOhuz803wZG78nHg8AfBOZvkYQ6k+Rfm9rw41SfCG08mxbRaZFPFVuP1S0yuLeB/s/rGqGDsng31cvhXFyqgjm3ZiAuJ/aySSIbw/3sGjkSQsaBwY3wVkh5j+4XPsBsu4b0lkKVpQi69jPh+Ghg7y8GeTqM+6Z/AeGIxsNn+q3dZ3aO4oJghkg0/w4s2jeSKveMfCJT4i8W4AXYUg4x3+J7lKW8dh2Pnzjc8n+eio7kr6OnysF8nqaK3Kl/UddjuzRm3XLLPlSV83gALxf39eGRdUVfhRhBTCprRN0XVIF2M9DMBnTsUH+7Ing//TQhg8m3bJzKuo9lEUDceIMttOngshKLhUHwDRdeCyUVJXf1wzfhbhgVUDcKCWhvTqUsGl+e/bpWGuis68v
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:57:45.6214
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b4b9f390-c0c7-41c5-3377-08df505ab6f9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF0000710C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9683

These two proposals add the wire-protocol pieces used by the ROCm native
context stack. They are split so that the generic read-only flag can be
reviewed independently of ROCm.

1. VIRTIO_GPU_CAPSET_ROCM, candidate capset ID 10.
2. VIRTIO_GPU_F_BLOB_READONLY, candidate feature bit 6, and
   VIRTIO_GPU_BLOB_FLAG_USE_READONLY, candidate flag 0x0008.

The numbers match the current implementation and are not allocated yet;
please confirm them or assign different ones.

The read-only flag restricts device access to a blob resource regardless
of the capset in use. A device that cannot enforce it must reject the
resource creation.

All components of the ROCm native context implementation are listed in:

https://gitlab.freedesktop.org/virgl/virglrenderer/-/merge_requests/1708

Honglei Huang (2):
  virtio-gpu: propose a ROCm native context capability set
  virtio-gpu: propose generic read-only blob resources

 device-types/gpu/description.tex        | 25 +++++++++++++++++++++++++
 device-types/gpu/device-conformance.tex |  1 +
 2 files changed, 26 insertions(+)


base-commit: bb1dd2e1fe89b862f38f15873d835a698b196f89
-- 
2.34.1

