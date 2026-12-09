Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796781961;
	b=kiqynGTXTXFarMcFHbKu/4lIEANeoJsU/63GeKT12KeCitZYR6X6JbOl8mrd4W6r5tbb
	 r2dkgfzs32q33dKdKlpgd5g/zXy+3/X2d6tV0/qzNupK+qxqnxfHn3IaLUcMcjGf1MQuA
	 6Nc7ufwYwoEgQSp7nT6pNVtdP3aUaCptG0kteHfKhIAI/aXsaNGyW2keP+pnS78fYn6GR
	 o7GbJ8Wj4c3oxfdjskxH+uQPUicobj5ZJCATall9L+08Y0xWAXNo3QgwZ7SvjarIAr+ou
	 RPZahJk8msk6O70XFzceqUUbdWt45W6Pxd6qK6KvI2AxguoqBJ1AVQuAp81JWbzYKgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781961;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=XEhEqaTWu5/Laj+kPbccQbJgWv2MfJor/zkO0bAJezc=;
	b=J0yUp2n0iFekeV4Ej1N664VQZPHk9eD6LWRsV7ZIXr1qsTsYxwSid1eZJ2TpH3bVNZDA
	 9iq8ylbfuYbUl7//94IHIsgzVyBzs40avP/a9rjiJE/t+qk5rPhSNGstRRWy2oQs+I4o/
	 idRa+QB0D1Tke6cuQx+vDEkFniiDn2Z/WBfg+zbCL0r37BLCPsXy77fAT+V3z/Uxe0vUi
	 soXxr6wKcauBIRVsNg+O1w14llZqcopTWkA2tSXyYdAgluViY0Oh/wEMGLugN+os+Mq68
	 x8aTNu/IELsm6QkcjjNaJpolTCoU86lwXRHXV6iMn9b1fTjxcaBwzfYoqE1N1tQGUMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="VH5nrw/G";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.69
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011069.outbound.protection.outlook.com [52.101.57.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8533606A32F
	for <virtio-comment@lists.linux.dev>; Wed,  9 Dec 2026 02:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8533606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VH5nrw/G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yHrhrmDu63GCLgW82neX9Q3PS0vy//urj804W5+ocl8EEU1KIU3PJr4lXQsqAHfTyLq2h38kgrLJH3yOXs5zMwnYX+XI2XApLiXCXhJA2lOHUUXr/hRhFz7t3LP6V5Qove/YW32Uqsb5V+DpWMsIRpSzTdL3DhGabJmOpnsditTq5XUtfWR7/cPOvxOa09iss5BSRGqrPEd2QFyfQK7E/n9gKLA9SV9bGFNZTaNymz3e7/LA6ZiWcbycxPWy41fJOf21vruizWv+xdQ74LxWdZF3+yiouMK6zdKoR6hKJKMzFlA417uzoIsrr8wXfxYyrRPllwZGM3Rg4PVS8dpuEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XEhEqaTWu5/Laj+kPbccQbJgWv2MfJor/zkO0bAJezc=;
 b=RflUXZIkpISc9YGUAnuKeKAHG0WGQRFuIl1hxdtyqjVNzW3LQkHGxV5FDN6nQ29NF2jdiYDlkq+4dPc8ykXtI2MGz2iGQmvB2UsEX3PKx6bOWdY3bMFxm0T60IBts2gzWiSPCYhS/GPNnYxGvGEyYQNN2VmQfg1tJNvDF53L1qwfIOy0lkPZG4pHSCWfMEHmG9dPQ+65N9MODUt/d8iSeLXoD4jwbA2KbaVu6Bg2mSpjsJlPbc1QRHsg/x3h7JDdM4skCXy5TtvUA+Y+xCj+kVg4nZIvhy6N1D/VYV9r5Wyv8BnOg/DZXyfVIctT30U8fX98FurviBqpYl/dEUveBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XEhEqaTWu5/Laj+kPbccQbJgWv2MfJor/zkO0bAJezc=;
 b=VH5nrw/GCglhuiJWCRDALNwckX6SBlSfm1SY6g+BbUr9HMk7gftf0StcLWcuOPqniF5boNCg6FeJ0xgDbzHocWIB0qzQoMHvIHxDK9DauYbfLTN4zqN2cPTigV4C4Jt6hfwSyXfDZhX2f1OsukJYgpco+Fvi2zIkW1HHc0qdZ/4=
Received: from DSSP220CA0005.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:3d3::13) by
 MN6PR12MB8472.namprd12.prod.outlook.com (2603:10b6:208:46c::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 02:05:53 +0000
Received: from DS2PEPF00006E21.namprd05.prod.outlook.com
 (2603:10b6:8:3d3:cafe::53) by DSSP220CA0005.outlook.office365.com
 (2603:10b6:8:3d3::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 02:05:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS2PEPF00006E21.mail.protection.outlook.com (10.167.23.214) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 02:05:52 +0000
Received: from honglei-remote.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 20:05:50 -0600
From: Honglei Huang <honghuan@amd.com>
To: <virtio-comment@lists.linux.dev>
CC: Dmitry Osipenko <dmitry.osipenko@collabora.com>, Akihiko Odaki
	<odaki@rsg.ci.i.u-tokyo.ac.jp>, David Airlie <airlied@redhat.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, Gurchetan Singh <gurchetansingh@chromium.org>,
	Chia-I Wu <olvaffe@gmail.com>, "Michael S. Tsirkin" <mst@redhat.com>,
	=?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>, Ray Huang
	<Ray.Huang@amd.com>, Honglei Huang <honghuan@amd.com>
Subject: [RFC PATCH v2 1/2] virtio-gpu: propose a ROCm native context capability set
Date: Wed, 9 Dec 2026 10:05:34 +0800
Message-ID: <20261209020535.1963721-2-honghuan@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209020535.1963721-1-honghuan@amd.com>
References: <20261209020535.1963721-1-honghuan@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E21:EE_|MN6PR12MB8472:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b12727c-b6b3-45f2-db0b-08df5598f42b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|82310400026|1800799024|36860700016|11063799006|261009223027099003|261021123027099003|261021133027099003|261021135927099003|261021130227099003|261021121427099003|3023799007|13003099007|22082099003|18002099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261026135527099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261026130827099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	MCpOu1kOzBqVODFVzJJN9YCqirTKhQtqbcQT1q1JOCybFTEUP3aMxIgUu1PV/Bnn2PyQFnWi1kKgEcTgZSoIrULLWlTsM7yS6Yh5pVEBhu/GIUczwicgMhUCWQuQCdlTeRlGjctoK9R7n25spCcdT7ZifGWCVytQ4cGGhfbSFhW0Dtntrd5mMGgs4FNrNW3Ai3lCEPEw3sI+9hrxPtx3lRIvlodnq6xi6UmqbPhynN5jJnOzfIHy0nHH2vTAU1WGPJBuCK9/2g7en0AZF2oi6bOQWgxHvgiYhgMSZ/dEXI7X1hmdHz4qSE4MTd24OhDjnoRcDb7J2bQRFiMlaVxW12EoEORK3KPJSZyiZEpYrPKXjgYF0AiUrgLTB0aliNZGh00ywoG7faFtTUyk94eJ93EdXnYV5r/mVJUYQbZYdi2nNMICMW4E0BUnZ2vJjl7EKAam9zPtUEk/JPY2kK86fI/4hsZfFDAEK9Sf37JZt3bLvaPkcuaY8gzq6ztjZtT4pzvzMip69qbc8c52hm7ZFfbOqRI/Npx/RW1yY5IOplu5oueoognYNTVUckaz1h3S7JMFWfhFoZ1AVjwsUrGWkzX/0gaFfCDMSJ1TDb2sbW4ap3lbckv7zEiX+NmZVBaAt3es3MDtkg3IQVfz3b9kWg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(82310400026)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021123027099003)(261021133027099003)(261021135927099003)(261021130227099003)(261021121427099003)(3023799007)(13003099007)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261026135527099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026130827099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	J/aikRRyB9lk9x5itezsT09AqDNhHVJm2M8JwdMsvvWiKTg7NWgHXDaOO6/Rwua9DyOv3xpEHso4wtEmnEvlMscN7DLf+ARLnKJFDOgj76yfZZ7nazbBYE3l6ni0037Xrj58udsBOxNfhKXY8kYjmIWHoeIZ/0WDh2lPqK+x/Lo8fPn7W+gbJ2EvRvvyiAr/LUokGkLA9nEW9gHnWILW4B2Q1RgsPfG1XyGO6P08zRMH2pE2x6R2Y1mRDHwMzYK4uXJYuk7e8FAbgcUpsVZr4uCnFGZ8eDTDQf6b44XOQGKe6I2K8ol1X1m+L3npAlVTriyypHPAGp3aLie6oWayqrUz7kiwWGduwyl/t0b6Hjn1NoaMUgIU5mLPVONqb3G9LUipvdqA7ZquV6JwiMJYPJKf+XqAtCPW6pU4S6/Me5emGQ4YwjXFrtsOBl+63rEp
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 02:05:52.9239
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b12727c-b6b3-45f2-db0b-08df5598f42b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00006E21.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR12MB8472

Propose capability set ID 10 for the ROCm native compute protocol and
point to its current public protocol proposal. This is a review proposal,
not an already assigned capability number; confirm the allocation and a
stable protocol reference before adoption.

Signed-off-by: Honglei Huang <honghuan@amd.com>
---
 device-types/gpu/description.tex | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/device-types/gpu/description.tex b/device-types/gpu/description.tex
index ac3b427..12ac0be 100644
--- a/device-types/gpu/description.tex
+++ b/device-types/gpu/description.tex
@@ -542,6 +542,9 @@ \subsubsection{Device Operation: controlq}\label{sec:Device Types / GPU Device /
 	Mesa's (mostly) autogenerated Vulkan protocol.
   \item \href{https://chromium.googlesource.com/chromiumos/platform/crosvm/+/refs/heads/main/rutabaga_gfx/src/cross_domain/cross_domain_protocol.rs}{VIRTIO_GPU_CAPSET_CROSS_DOMAIN} --
 	protocol for display virtualization via Wayland proxying.
+  \item \href{https://gitlab.freedesktop.org/virgl/virglrenderer/-/merge_requests/1708}{VIRTIO_GPU_CAPSET_ROCM} --
+	native-context protocol for ROCm GPU compute workloads. The linked
+	proposal describes the capability data and context command stream.
   \end{itemize*}
 
 \begin{lstlisting}
@@ -556,6 +559,7 @@ \subsubsection{Device Operation: controlq}\label{sec:Device Types / GPU Device /
 #define VIRTIO_GPU_CAPSET_GFXSTREAM 3
 #define VIRTIO_GPU_CAPSET_VENUS 4
 #define VIRTIO_GPU_CAPSET_CROSS_DOMAIN 5
+#define VIRTIO_GPU_CAPSET_ROCM 10
 struct virtio_gpu_resp_capset_info {
         struct virtio_gpu_ctrl_hdr hdr;
         le32 capset_id;
-- 
2.34.1

