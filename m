Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796781956;
	b=zOtNun60PEDQmbePq41aqhgjoa0gyD9AeUldU/H4i4OulplxmRo0YvqGwXPdNm4OgzEp
	 KEDuylbFzXZsihMxdObG63BKJLlII1mfl71PLRfoAEpnHpdkTrn3ErcS/LZXx2HBvhdZC
	 JZdjg8/U1cketQPDxndoGVmaOl8uZlWwRG0SJM06loytFDMws0YVQCyCVw0VT/UUDOTcX
	 CgUHt0stzvTLqrDX9sl5qyMWXWiusZe3BV6XJW0RTsV68yBinr8vET20FjUj9UULfGpE/
	 xy7maqR3ZJDK8YfT+HW/aMr1MTmOySaQPULWFqT8/XqJwD5IpJjFa1ZajAAqexC7Vlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781956;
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
	bh=45PH1NSbKEcEquaKNTTRQGKtireTfUlI25UeL3IRODc=;
	b=zJ9996nGUTXbm7PmZ8MWuZltxenXRVfCnTgBynnB9ThYb31rG2PfRyKG1iP1bIGwZav4
	 YT7+XAuUF2Cz2BFiOf5ItXeLtC6mErjk9vUTkb1oq/MeYPSsLvmIqUgNqocrhbNp+IH69
	 h8sAChBgdMHDHkczIgjgMfLYe652QS6wVuo93MfMEurGLeoCwEcBE/MxnH6U1y1VzisFx
	 i8WbC+qzedG7HzSkpaS21+Oky/wA6PmfOSxUZNx2EVsByFIksOt86TO/MyaTb/n5ocqfW
	 aXHvo6GL0Uexmgm9KSHWxTLAlTLF9Gb5N7EltibObFCfJhA9IMCqExPcG5Su82qLzbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GezZoLWh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.1
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011001.outbound.protection.outlook.com [52.101.57.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C1B606A335
	for <virtio-comment@lists.linux.dev>; Wed,  9 Dec 2026 02:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01C1B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GezZoLWh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Os5gp0UEaXMyI+fcOPkC336SFflGpmYpSvHwCLjR0XnSyFf3ZNEAQbdKDcWlb2VI3qN9xz8xz3dUd4htV1wgJJEYh9OcMTm0pgzw2HYZo8iWjuVGpC1OPIrUBHMhLiwZ0mtnGmlA7O/MTmk/cu3xO8kqkOQ+ySdVml4tOXY+e7CSelLd9GjlYMKGaSzKy8eDHHWP76cOOaulxWv9cXc7rMH6tHdLrwfxRvMmRSCi3yW5+uLPI9aMWdfuSNdknK6r+/UwmXnj5xVUOcZLAh/eJKyjixDtxZ6TnY6t/crTTb049P8UGbddBsy2N+0wBj2L6a2YTJN4KdVvgIkEzhTQHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=45PH1NSbKEcEquaKNTTRQGKtireTfUlI25UeL3IRODc=;
 b=LQpEUTl7AeLsQlIVmkav8TT2qItdH1q21h009ZZxdvRg1ZiTYM3QO0Vn6nUQjB2xzxdQH3d8z1OChbXEB1Dth1OOXjbOJar1ZECcq5LcWco7ABwFKoIN8oQlrqbbEnbMUfgkmy3z3tLJAzqXSS7voJnFSlnlWLnbOLmk6pb0mjVg46UAOOWTvPEQzLODo5uMArEH43yRInVKmoNyd1TmPP1o/7Dfs+bceDnGQR7W5yuPaxrgV1ivvGM68uM6ZjJ/dfnFwM0naRoVcYR0frpgQ51mcpr1MrYWXx5Ecasov1H0d+GFAQFTAF9Wd449hySX/+ijN84QcT7b7GbPOOceTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=45PH1NSbKEcEquaKNTTRQGKtireTfUlI25UeL3IRODc=;
 b=GezZoLWh3ep/pJWEpFhihIMhlVjNm7uLyrBx7hPXVuV5emPnOsjT7LWnUemjeK+hGakBTCQICmS5tavK3Ok0p1OCPn81dAzfxnjIiNW36EufMbeWFIfi/KFtHMCSEGyjabX06qBMzWXgx30WQa4Wj0h7sx9wXiBZQVZASm6i/bY=
Received: from CH0PR03CA0340.namprd03.prod.outlook.com (2603:10b6:610:11a::28)
 by IA1PR12MB6092.namprd12.prod.outlook.com (2603:10b6:208:3ec::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 02:05:50 +0000
Received: from DS2PEPF00006E20.namprd05.prod.outlook.com
 (2603:10b6:610:11a:cafe::7d) by CH0PR03CA0340.outlook.office365.com
 (2603:10b6:610:11a::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Wed, 9
 Dec 2026 02:05:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS2PEPF00006E20.mail.protection.outlook.com (10.167.23.213) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 02:05:50 +0000
Received: from honglei-remote.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 20:05:47 -0600
From: Honglei Huang <honghuan@amd.com>
To: <virtio-comment@lists.linux.dev>
CC: Dmitry Osipenko <dmitry.osipenko@collabora.com>, Akihiko Odaki
	<odaki@rsg.ci.i.u-tokyo.ac.jp>, David Airlie <airlied@redhat.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, Gurchetan Singh <gurchetansingh@chromium.org>,
	Chia-I Wu <olvaffe@gmail.com>, "Michael S. Tsirkin" <mst@redhat.com>,
	=?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>, Ray Huang
	<Ray.Huang@amd.com>, Honglei Huang <honghuan@amd.com>
Subject: [RFC PATCH v2 0/2] virtio-gpu: ROCm capset and read-only blob resources
Date: Wed, 9 Dec 2026 10:05:33 +0800
Message-ID: <20261209020535.1963721-1-honghuan@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E20:EE_|IA1PR12MB6092:EE_
X-MS-Office365-Filtering-Correlation-Id: c0dcb550-8c47-4d42-8e00-08df5598f26d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|10067099003|18002099003|261026121527099003|261021121427099003|261102123227099003|56012099006|261009223027099003|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	H2MoAdG1hZIQSJUC49SOOcNPsmrKo3m04AQX5lntnXjzQWOBbxcvPO5oq+RkgURVUBgwSNojDBB2Eyrd+PKq/PHGoy4jxT8MEKoGVf7Squ6G/rKSZxdC8epNy2lUYP24gPtW2vvH10LtMVDW7HFgmgKfOkDNf6EDHVrAr5qxuNMj+x5PWscLZcA19EvF62H5dGoa5n7XMTrUvxOYXNvP0XLhjEw2Xr7EOmLubCR94fGJxGEz6ZJfHKrAoKCQ6l0BbtH7UG6moCOgN7WKal56lEk8CPy487p82eH1rpMqiUta73E+PAtGeEe5Xcj5aUxnbenDffoSQgdQgKOBtUDXtsJZXCCB5lWhgXq4w96AwIM9DuPIf39cFiOvQveFjYYD57ejR7RXtxk1pgNLY9DhAt2G5u3Pk2+F66rSkWEzbdM7yEohqINAqUUJRCOu9weGHpv1b1Q8OiHXW3B/TCc1ICx79FpjCEQvIRCQCv7gdvURdgicnz6zbHh9UByHdPZ4eWrWXDeX9sNPAA5CD7TrJLJmGl631CaBN2AfW68A6Tw95ACTPiNu4R4QA9ygclysgA0nnu66iBy6OZHou0HZI/C15ur4G43utk6fUhHhQBCpp42BSJTsEefd6Hdf191wqQmzmCvLXie3XInuxOwthw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(10067099003)(18002099003)(261026121527099003)(261021121427099003)(261102123227099003)(56012099006)(261009223027099003)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	THH+Rs62PANgn1QVwp2SlWeIY1bPU/sWUEwRmAkQ6uS0Qys63dVDyId8K3N/chEMkUSB/PVYrUwfvdhtEYxFv9b9HB1A9i0MGvb52dnpx4sAZshqZ9Xwj9HEVfkPeapyMsGnN0wBqtEY4Xk5CaOn5evLraxD9vhuLDrx6NWucevp8LIlz4+hG68FjdyqxkwtI2+htVKw5iWZP5ajQXkJxekuEGckKZYA7Lqen3Buyid5XBlzhmLJpOKQW9ba4IZYkevfwklv+NAIpgqXRVpGy+266r5/PPE2OE/OWGyQ1WBoZ5cey8ZN/E7Vwpq3TX+3ISTcMrIXUSMC29VNIjqlrMdnWiATt/HMm3EXUEF5xLaNPwsXJ2/Gz6wR8Nsf0TNgL/3VWhP2gyhdhoFK8YD6Vr802vhP5GAgsJV6WC1/Vz0iimD58SUuHPVYLTyHv319
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 02:05:50.0146
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c0dcb550-8c47-4d42-8e00-08df5598f26d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00006E20.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6092

These two proposals add the wire-protocol pieces used by the ROCm native
context stack:

1. VIRTIO_GPU_CAPSET_ROCM, candidate capset ID 10.
2. VIRTIO_GPU_F_BLOB_READONLY, candidate feature bit 6, and
   VIRTIO_GPU_BLOB_FLAG_USE_READONLY, candidate flag 0x0008.

The numbers are not allocated yet; please confirm them or assign
different ones.

v2:
- Patch 2: limit the read-only flag to VIRTIO_GPU_BLOB_MEM_GUEST and
  leave how a context uses such a resource to its context type (Akihiko,
  Dmitry).

v1 of this series is at:
https://lore.kernel.org/all/20261202095728.1127178-1-honghuan@amd.com/

All components of the ROCm native context implementation are listed in:

https://gitlab.freedesktop.org/virgl/virglrenderer/-/merge_requests/1708

Honglei Huang (2):
  virtio-gpu: propose a ROCm native context capability set
  virtio-gpu: propose generic read-only blob resources

 device-types/gpu/description.tex        | 23 +++++++++++++++++++++++
 device-types/gpu/device-conformance.tex |  1 +
 2 files changed, 24 insertions(+)

-- 
2.34.1

