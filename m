Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813268;
	b=fW6edjBxPg1cj/p3SKKi9xMgDGMnZ1D6kTf+wh8pUGxwF0yMkPC7UfyJ6TaDR8eZbQKr
	 ZwjBv1TEm9l8F8dggZWbhsMdDafuoqGdzlCTsiqC0mu7PeY/JPj8bHKF3pVbCyUJUuSJZ
	 ZvOVfA0jPYjrR1U2labQrERpqZSz7BKoxva94h7GrtLKZDC4ZIZaztYyvMRfIm5ejUZw+
	 pi94GJrRJz77AJ0UGv05eIhnjBt0io8AvUyX8e1AB9FZWWE+KQXTYo58Ox5qwMF3zNYPr
	 +QtN36Y8SwriVDtE7bu/pyArnK3OQTaNUbFkO/AK7+TBpHnmlBoqNg49kN6vzRM752w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813268;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jYFqK7BHymhofEooaPLvKTaZIpYMdHUAQRC6XNjQWIc=;
	b=VdUuCTwTQa2Bd4/YgyP1wnWkmCzD3UPvqzw1/AwId31OWbmAcdRkmJ8d6weS06e0baDo
	 EjCoML6KF9HfmBhxs2K2ujKdAOtDrcKvFURtQZXuzJZAzOTwOm+c0442UP6CJP4vMMfLZ
	 tmYHKEyrOHb3a/vnn7lSHPXR7sll7ztU9NNddBvmSB8Ju83j+Z7PYQYnSI6z1iQBP6oyG
	 Hlx44M9lFP/A1ETF3LeFq/hpun3nSjKaVSmmzMg6pygiNkHymuSND0687OZ878MZYoqOh
	 YnzQfnm0wWSwU1J1C3AscgbzNVNNPN9/fUA4a2MmL88+g1f6OISCCpwKprap8uICwpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HfN7Syhh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jLXJz/RJ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1015A606A31D
	for <virtio-comment@lists.linux.dev>; Wed,  9 Dec 2026 10:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1015A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HfN7Syhh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jLXJz/RJ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AT5eQ010058
	for <virtio-comment@lists.linux.dev>; Wed, 9 Dec 2026 10:47:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jYFqK7BHymh
	ofEooaPLvKTaZIpYMdHUAQRC6XNjQWIc=; b=HfN7SyhhsAQnA3ToYyMegod0J/D
	uC2WdRvXP7xZmemhmIiQg/mg0W4y7T0bzL7kvogx6+NuAyeCbwk+xM3kTLAKiVBs
	oROnGr/xuju3/sh3l650gb1f8jBtMA5EBfC7/PGwDhqLf3S6jg2DkFrZOh/KegK5
	gH01rpoXF4e5UsYnx0xA/+gnYv46//AyrYKGbUvFvkU6ezE5hSl33BeB9xfrITQz
	PgmzibWimBTMH2p9KdVfR2epvgzIcbZolUBTi3gf8FZE2IXwXXBR8fM4ewHKnh8a
	x7tmv2lL6PLfxqm7T3K88ERVPMkl0LWQKqd1pUmbxsg3icBVM5RoNp849uA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591824x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Wed, 09 Dec 2026 10:47:47 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55bc8181defso13921061cf.0
        for <virtio-comment@lists.linux.dev>; Wed, 09 Dec 2026 02:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796813266; x=1797418066; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jYFqK7BHymhofEooaPLvKTaZIpYMdHUAQRC6XNjQWIc=;
        b=jLXJz/RJWh+Y73pw0+oabyrX5UhkuCu8yghwBFMEiDLJTAKVuTQW4CN+BTs1nrrMrV
         i+ZHwE/vT56YR0a3FhPElWLiS8AWCWii42+SRV2cCAD8SRw3RL0qmWpBHkLeJbc7kdwb
         RhpQxj/FHaig5/DtFuuaxFEtZ40LgnlWVT/P6tB9jwUmld6XMnLjGcAweJDsGBhEZWfs
         8SCFKJoj9pridBbZydkWKHmgPBfK/NjcRR0WL8iw6871LR+QKKruXVZJVd3ZY+ZBjbY1
         6kiohCmfcmIw+h6KMC2woRb22lAk4EzSpm31YKYDl36QBWNbMqtT4eNxKJQ2WOD1YYeM
         cG+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813266; x=1797418066;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jYFqK7BHymhofEooaPLvKTaZIpYMdHUAQRC6XNjQWIc=;
        b=pIFi8KJm/gsMHEn/f+qL43+CFc/Qpnq/dOqfxwbDZ9deib/ncB6wwhLSoIEjJ+nBK1
         1hWJZh6n8r8xV5ZVmqTNGNniX6GPnjNCihZirQKqn4gGIx8ONypmrXCVWz+QyDajbhID
         /T0fEbgsO9NJGffbrTc7ddwC4q9hJEzy/JXvwR63olmKUf7sQV6pdQjwSK15W0qmCMJY
         YI72u1ksHyPonOB8bO9KQZHjQJsyzng8M5Qdfu+nsFIF1FI1udd8nfhuPeit0iBWPkX/
         C/VWFPJ0oqfnAIyndtX/RJpKY3Aedy0PmZKgND2MHyoA1KhjBP789iU5DOSg+PDK0UJE
         7tpA==
X-Gm-Message-State: APuU4Z8ni/8I6svzQGDGSLkDKjfv2ixVlHqKotoa4fejGsKvOmRXt9Ok
	0D4Y0FYTb92AnnormcVEuWsw0dIpz31gibf32jyNBR693NW8i4a+V7czy2qOrJF3qLTEn2s5Cvq
	7z7RFukzT1OT+l9Vnvj1M2s84agkWFfaa4zgPCUPaCLojSnfHJJFEsI7ft70AogLq6x5yo6Wp6I
	HymA==
X-Gm-Gg: AZFdTZfnXs/1BMpJ9mgH+cOFJjrWYOrgCUVNscIjdtidkXnGjUPIEUADGetQFnBnhnC
	j1q0gYyYwGKtNnMqMyu6TdTQAPvYfWnGicE+Q28y9TJEpLINU5y2PS6lx78Tlw0xwzXyF7xFK0B
	jshHafn22r8snCItiAXb3wD9oFPf9Ke2fL6L0xuBo5rUZbH5mfrrTXKtDoBjzXX2LflRrQpNMXG
	F67HfSzto52wFcWK4+IlVzHoh/D9URKXRIRlyjZYDlBxL6yAMPq+3xbmTiQIwECOVgZTGldwtK9
	O/ICCwdqcf1fOLlsYLc3Npjuk+u46obbq/Z11A/XjcpUAMsrslZJbUbtSARmyu89cCeWMYs8t1h
	/QJ9GRPpaNOPNohmK/3g33FHnsAX+N5xn/J07OtJFjaY2dGiQNj5/Fucp0mVJXsyqx3A1tPtwsT
	Iu1D4e
X-Received: by 2002:a05:622a:4819:b0:55c:840:1307 with SMTP id d75a77b69052e-55e7da3b968mr27676651cf.20.1796813266019;
        Wed, 09 Dec 2026 02:47:46 -0800 (PST)
X-Received: by 2002:a05:622a:4819:b0:55c:840:1307 with SMTP id d75a77b69052e-55e7da3b968mr27676411cf.20.1796813265562;
        Wed, 09 Dec 2026 02:47:45 -0800 (PST)
Received: from QCOM-LDTZRie9bq.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11da3e85sm37497055e9.9.2026.12.09.02.47.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:47:44 -0800 (PST)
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
        Peter Hilber <peter.hilber@oss.qualcomm.com>
Subject: [PATCH 1/2] content: Reserve ID 52 for vendor-specific devices
Date: Wed,  9 Dec 2026 11:47:06 +0100
Message-ID: <20261209104707.5845-2-peter.hilber@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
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
X-Proofpoint-GUID: 6Eqifth0IHX8HptqPHcUs5-xnSprz0bP
X-Proofpoint-ORIG-GUID: 6Eqifth0IHX8HptqPHcUs5-xnSprz0bP
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b1931d3 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=RCgAR2fcto1TylKSSCgA:9
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX0QImZtqDVonz
 U0ixwraumKhzSCEmqXoivi/+QCHguK25qZEAW092NZNrtaHfb8j3+PbRofLkv1NZ4k7WoSvD5dS
 +PDneqx17BPxIraQ580iPIYJN3lVZiI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX8DVQCPSpn/Ey
 Jgqod0HqG9SDP6zB+OpJfJqjfbt4lPhzrJ/COVv7ta82tRMJLqElvlJ233BrryDrGZQi1DqBwsR
 g99l3vycjQedcoqYajqt0AY/59WL+SF/sRgyGMi8nS9yFS/7glf8h/PyxcGryLergXRv0aRfelA
 KRsaj0AEXCHSs8LO3VdSWnKgqDENl4di8vL8ZBaHnH2ymPcFL9TgXhYyXlVhR4Cf+L9ozp2B7N1
 MdvK1UAda0I+/emUFCsLMCI459SGM/6KRzT/PjyJ2sIjFoH2NtO+DfBy44SACSO8iX9ucgX6WIG
 +iHRKEETh74plD+oisr+PEswlZYlg/E46Zf9ca0dEhfdHIWOxoMDT+OHwG5hnrDiYJFtWBYytc1
 vr6upcLriW/cKw2o5V3bJrJ8OSRVpBIpnZ7ZR2cKeFt9k3YPIhzggznVm7E9zV9jDvEJQDGsUbq
 Y12jh5F7A5AA0NZY1aA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090039

Reserve a single device ID for devices which are not defined by the
Virtio specification, so that such devices do not use unassigned device
IDs and do not need a device ID reserved for each of them.

The Linux DCP display driver series is planned as the first user of
this device ID:

https://lore.kernel.org/all/20261126-jshekhar-v3-dcp-v3-0-f1e9d7505039@oss.qualcomm.com/

Suggested-by: Demi Marie Obenour <demiobenour@gmail.com>
Signed-off-by: Peter Hilber <peter.hilber@oss.qualcomm.com>
---
 content.tex | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/content.tex b/content.tex
index 243ce2dde36b..f962a6a2c4d2 100644
--- a/content.tex
+++ b/content.tex
@@ -805,6 +805,8 @@ \chapter{Device Types}\label{sec:Device Types}
 \hline
 50         &   Video encoder/decoder device \\
 \hline
+52         &   Vendor-specific device \\
+\hline
 \end{longtable}
 
 Some of the devices above are unspecified by this document,
-- 
2.53.0

