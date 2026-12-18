Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631533;
	b=MW9liaqSTy/KqxnFNF25iJiI/NCW9797cUhxhR7dHrML3enVkn7QBPrT+dCwmJc/2bAV
	 XV0GTqDy4Mv1Ks64UGd5mfDtCK9pg8WBlN46YIrLcx/5ktho+n2a2JyeKKkfNicT9+N//
	 8s2YkbtPS+XbAdwGUIiijy3bPSkQMh0uFz8OikAjyQbY/KNjO9i2p5okruter26lxw9t7
	 7pbJzCw+Dn2hlxdNGzB6Aw6pTflTVvP6lzTYzP0jBRQHsatc/lrFh91Bo4zEdOF0iuTuL
	 DnKPZZFsKBJuIDRUzExXYZBxYeixOjtVIl1SNs7dApzJ/Z5j0kWLSSqCpHFpeeNNy/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=p+dozfdfd5wt/vtRXLkWEMfh+i83hiAYDRVluLwGHFk=;
	b=1Ibxdxi4SEc0U3l6wxVQbdbE25B3wyIz3tCoMtgXSyaNdk1h/ntgSy1GJWH0FF401PrM
	 di3ZfmcjeZAH+onCs9DaBZZRxdofs0mGnwVpDqBpiuVEu6An6YFqJ4JIMHJgiaeIgKc0N
	 V7oA61bR81HOrllrXyzAU8yOeY344N5BcUm2WORUyaHSo59Sreq/0IInfqsXNsBY8kv+h
	 mKi3AyREXnxrQhNNhuMuVEj4u/XyQE9upcvoUzTKpL70ANAqJRfpfbsmfoWgn0EyQX/Ee
	 z/74F7/UU7mUSRn+b+8olLwmtd/Dms6E4LKvVETAaJVCG+79IEimJE8wdP8mBziuy1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S0uEF8et;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="OI/SYyc3";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD75606A32D
	for <virtio-comment@lists.linux.dev>; Fri, 18 Dec 2026 22:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD75606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S0uEF8et;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OI/SYyc3
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQUl63678699
	for <virtio-comment@lists.linux.dev>; Fri, 18 Dec 2026 22:05:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=p+dozfdfd5wt/vtRXLkWEMfh+i83hiAYDRV
	luLwGHFk=; b=S0uEF8etcovQfGC8GqEVVbT7wPgOnQyvK0/LdtrrNloz+RfyIdY
	SmcOaQHOp+0/XKX/bvjWrH3cJ/M7kJZELh1MwogsFpjLuivFHRJMwYORdn5VDMVT
	kF22yrJrLAGKY7k5IZEPFW6IlWJLoXiBQuhZ9Eq/PmpEwt+WAUufxPyKjy/ARPAA
	m60bhO+bwHrlv1vYUCCcpkLfLoWapas+vzams5URDTIFbu9veWknQ2SuEptc28fo
	VR89UuhO/8CreG0vsdIHpVl0gaf8EV4aDabJ2wEDytlvgPmU6iRUra5PzO4XGrFr
	5pQf7FLkJpfzJsn0mWF8uQTX7yNYgg3mscw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf12tb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Fri, 18 Dec 2026 22:05:31 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2005ce21so457959885a.3
        for <virtio-comment@lists.linux.dev>; Fri, 18 Dec 2026 14:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797631530; x=1798236330; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p+dozfdfd5wt/vtRXLkWEMfh+i83hiAYDRVluLwGHFk=;
        b=OI/SYyc3yY6BfhuWclH+Otmv5J8iqVIKc+SkkEFKmQpsSHr5bVhZHcrrZhHFzzIHeM
         gpVxomhM6i7GT5ThdFPEva2Gm55ufrE1gCcwyFbPpL7m3ONlILXqi6LxHknEoe5zDaj4
         YUNoFYqPaEX3ulo4sMcE7OWZR0emVEe/bA4BAP3uBQxGbVWoha2P1XFWvZ/u4BPYyD0m
         pUcRR5dYt0hWzlX6AzmVNExjnCYfX2zMoM7n6omTNDLzpxyy45N0Etsyx3Cw92i7XSW8
         8kk70wPtpjwDa4ZNm5lcsiA9sxvCA6vi9Trbiao5oCStolEHtCLhBSGdaAcqg2rwD1Dc
         aOqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797631530; x=1798236330;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p+dozfdfd5wt/vtRXLkWEMfh+i83hiAYDRVluLwGHFk=;
        b=rlKJJsM3G6GQ9cm565Y5+XqsGtnMDl7fUspy6mA27F1k3TeNROmFPBBB8Kubk/XEKt
         TYG0IJI0fEb9VI4aAJzggDwgAEXDBFJqP6yxo11XZI3lnzWVjBqgzYG9ao7fhAIbTlsm
         c11PzmlsTV8DO88TQwSOd5q10fQDZdDxBSOyLLVSIktRLFf4rupYomVAVmQLQ4ri223O
         2CTOdM2BOrqmpv6E2TeM9s6HI81y04U/kf7kjA5yDfZOkYepkk9CN353jg0phyz+AOzn
         RXJ6QHTT1jDghPr6WbJY/1ShKW4CKFTlPoGxAyuzWS5iGpk/b4MzMB6csyAvuMq7bplP
         dqIQ==
X-Gm-Message-State: AB4q+uEdNa2hGb1GhfQhCjplKTEtr4ElqB3qBxlJa/KhXMypcyGbFhKf
	f7xAEhZFSQ+7SUd1IwoLdqKgaUSOGLqxXlEzChE1MxpEwzw29hBmaCVu557QZ7gwfx+IZbBmTcd
	mLxy6Z36RC8ZGm2ZCGayN0w3K0Eega0jjB3jRQP95nAUoGDsNlWkV8XrG83WUB5NmxYXko75wev
	34pQ==
X-Gm-Gg: AZFdTZcTO4W/6ZAH28UANaxnpEBxLyHr1bGsiZUeky9YiRHuYhQfUKPweAc1UroX2Q1
	fa0Or6kUOQNtputxP+PEJY1bGbTdvDoOnfxwBo1/jpcnmdJW17eCE4mOZ6gvBc/ezPdMdQjsGrN
	vMG8jYm9rh2upeabiiUMZeN8VQI6D0tbR3IWzezk4nDYSJL4IznYrYirBnejC0DyceVN7AS1+n1
	KH0NEqHDzmRRy3vIL+CocUgjL23klTVLCchedsTt2zhLuE/2idYAukPY8IpmbjAVH8HHxfr0jMB
	vk1lZ+aIepsIFPL7etJ2CEiAW9IczmMsfHgwpyFtPpMTAGCgJ4rCnqR75QWfDATMK636SRna8mC
	6A1kw4lmaaoq5gY3mTrTt6JLpsIbcvClPMQaZzZBMkQGe7odcKw6gbivNzpWASqwyoqGWkmYGO+
	TGVVzA5l42XITaiyA=
X-Received: by 2002:a05:620a:17a9:b0:94c:6567:1f90 with SMTP id af79cd13be357-9504a9873bbmr721653485a.8.1797631530573;
        Fri, 18 Dec 2026 14:05:30 -0800 (PST)
X-Received: by 2002:a05:620a:17a9:b0:94c:6567:1f90 with SMTP id af79cd13be357-9504a9873bbmr721646185a.8.1797631529948;
        Fri, 18 Dec 2026 14:05:29 -0800 (PST)
Received: from QCOM-LDTZRie9bq.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aecf5dsm68026435e9.5.2026.12.18.14.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:05:29 -0800 (PST)
From: Peter Hilber <peter.hilber@oss.qualcomm.com>
To: virtio-comment@lists.linux.dev
Cc: "Michael S . Tsirkin" <mst@redhat.com>, Cornelia Huck <cohuck@redhat.com>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
        Parav Pandit <parav@nvidia.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Matti Moell <matti.moell@oss.qualcomm.com>,
        Jan Kiszka <jan.kiszka@siemens.com>,
        Stefan Hajnoczi <stefanha@redhat.com>,
        Trilok Soni <trilok.soni@oss.qualcomm.com>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        Albert Esteve <aesteve@redhat.com>,
        Peter Hilber <peter.hilber@oss.qualcomm.com>
Subject: [PATCH v2 0/3] Add unspecified/experimental device
Date: Fri, 18 Dec 2026 23:05:22 +0100
Message-ID: <20261218220525.18995-1-peter.hilber@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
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
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25ae2b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=VKzQYD92tzBSB92D6O8A:9
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA4NyBTYWx0ZWRfXynH/6l1loSAt
 Qlqn81o56YLRF7uDeD1QyuS3Lk9ap5YudZghwHG5FYC0q3LamgjX7inpbs9lOKg9CAa6lKFrSIF
 MxH+LUR5jXJ3S3geIfXEcph52R8XU/s=
X-Proofpoint-ORIG-GUID: nDflSXEh0rLiTX_CV0MyfXC85RNm7AFr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA4NyBTYWx0ZWRfX/Qh5fSxJkqwK
 qc/z2ayfbqmj5giBecvH8OTy1/9puDwe5sPSb2JUHr1vnReO2QjFQUH+bk6fJHyGZjDE+4i1/Dc
 8maeMXWXCS1GckzOc9XtpeEa78VL8kbVMEmdOHIyPnQEQMyaE8b65okOMHSbCHekT3TdcbBeE1U
 33JNfEJaeWZYKkN4OOrXcDmsremV9Hc9iZEXxHU32iUhXlzpvH8GwoJ9/wgtY+m7tVi9d1/jNaH
 rxiOPcwG/OPmZ6sXlMHuW6n6Q7yBeTKLmu0aZaShjBGuRRQDp0TWvk0O867RIRWUyDBgEOBFDKF
 1qaK9z80cdRzYN21uJS5W9I12klDlOajhfxpwSuTKNO+ssfRtQkAbhn6j0XZRZ0XNbg//YnhAVU
 cKvFkJWmBVmxmTqksjoF7CQ57xkLp3kvmnrZuxs4wnvpm4aBjlMVgZ+SjlxZXL/RWkxv4IvA5iK
 kLf9T7S1rhHJVRmdv3A==
X-Proofpoint-GUID: nDflSXEh0rLiTX_CV0MyfXC85RNm7AFr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180087

This series reserves device ID 52 for unspecified/experimental devices
and adds a minimal device specification for them, as suggested in the
discussion of the QPSFI device ID [1][2][3][4]. The series supersedes
the QPSFI patch [1].

Unspecified/experimental devices use generic Virtio functionality, such
as virtqueues, transports and feature negotiation, without being defined
by this specification. A shared device ID avoids reserving a device ID
for each of them and avoids conflicts from using unassigned device IDs.
The series also updates the "Creating New Device Types" appendix to
recommend this device ID for experimental devices.

The Linux DCP display driver series [5], to be updated, is planned as
the first user. That driver is intended to be upstreamed.

As the device ID alone does not identify the interface of an
unspecified/experimental device, a driver is not selected based on the
device ID alone. Instead, the normative statements require that the
driver identify the device by platform-specific means before setting the
DRIVER status bit. The platform-specific means are beyond the scope of
this specification.

For the PCI and MMIO transports, the driver should consider the
Subsystem Vendor ID when identifying the device. The Subsystem Vendor ID
0x1AF4 is not allowed. 0x1AF4 is used as a PCI Vendor ID for Virtio
devices in general, may be reused as a generic Subsystem Vendor ID, and
is as such unhelpful to differentiate unspecified/experimental devices.

For experimental devices, the prohibition of 0x1AF4 might require
implementation changes, since the Subsystem Vendor ID may be set to
0x1AF4 by default, such as by QEMU for virtio-pci devices.

Device ID 0 is not suitable for unspecified devices, since:

- the device ID table designates device ID 0 as reserved (invalid),

- the MMIO transport uses device ID 0 for placeholder devices, which the
  driver must ignore.

Changes in v2:

- Require the identification before setting DRIVER rather than
  FEATURES_OK (Michael).

- Rename the device from "vendor-specific" to "unspecified/experimental"
  (Michael).

- Rename the series from "Add vendor-specific device" accordingly.

- Add requirements on the Subsystem Vendor ID (Michael).

- Add a patch which recommends this device ID for experimental devices,
  instead of using 65535 and working backwards.

- Explain why device ID 52 rather than device ID 0 (Manos, Michael).

- Explain the motivation (Stefan, Michael, Parav).

- Link to v1: https://lore.kernel.org/virtio-comment/20261209104707.5845-1-peter.hilber@oss.qualcomm.com/

[1] https://lore.kernel.org/virtio-comment/20261021180031.7175-1-peter.hilber@oss.qualcomm.com/
[2] https://lore.kernel.org/virtio-comment/d4a11a65-ebed-41c9-8482-cf0ec94dce79@gmail.com/
[3] https://lore.kernel.org/virtio-comment/CAAjaMXZgKGWL0dJJSh74Pf20EezY8zPOsSg1aNkp_ssvXuP7BQ@mail.gmail.com/
[4] https://lore.kernel.org/virtio-comment/20261022091645-mutt-send-email-mst@kernel.org/
[5] https://lore.kernel.org/all/20261126-jshekhar-v3-dcp-v3-0-f1e9d7505039@oss.qualcomm.com/

Peter Hilber (3):
  content: Reserve ID 52 for unspecified/experimental devices
  virtio-unspecified: Add device specification
  newdevice: Recommend the unspecified/experimental device ID

 conformance.tex                               | 12 ++++--
 content.tex                                   |  3 ++
 device-types/unspecified/description.tex      | 38 +++++++++++++++++++
 .../unspecified/device-conformance.tex        |  7 ++++
 .../unspecified/driver-conformance.tex        |  7 ++++
 newdevice.tex                                 |  3 +-
 6 files changed, 65 insertions(+), 5 deletions(-)
 create mode 100644 device-types/unspecified/description.tex
 create mode 100644 device-types/unspecified/device-conformance.tex
 create mode 100644 device-types/unspecified/driver-conformance.tex

-- 
2.53.0

