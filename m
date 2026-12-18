Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631534;
	b=HBw0rTnF6DnJk7DKMZsMtq4rRlil5+y5bvHgpEQkPcKmI9vdgeVPI2HoryeHXyrxo4vr
	 ZjgM4YayOP67+tSI7W7IW3lh4GpDE/sGCvHyuJ6SqlB7skc+CnreTAQVa0jyGIGZaRPBP
	 ZA/WudKq2iAc+yiK1BGxurQo17rhdGUEiYWK1xIklDaWRF3bef9+XWJvbIRiL+pqEzm6v
	 nWCKV55JVtY0ODYkPHeO081nBBQy5FpCWEJT2C4gJJqDtuwOB9IMxXwuNOYXsUdfqfjvb
	 qxPFcy1oJOnWSqLzaRChxRAJqlf9BYaGXdsF/YMd+vvM5+HxAJ/NokPEa6fLo2MvUig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631534;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HbNkisqXjvwjgGJX/QqzuFeEHr/TGFPoO57vgbMC+FA=;
	b=XL8cULrueVqaiDigMAbnDkmWoK4YA5Hahfj54sODysxgoMWUWd9KMT3p1Me+bEF5zLvr
	 YYw18hAo4aveZNFW7szUECQnTZfHgYx7O74bNm3x3untA9GmlKgNPGJD8HriQPKARvVDm
	 u3qYl/LTCSNhGY+8lpaz81mpdyYbShYppqM3sMWCOm6kdU20XRqj6X5rmXQZW7rw8RXjW
	 RY+F6gQrkTF/LZgW1SYjOuRX/w4nrip0F68uOc64Gl/txDH6V0Q02zoo5sfwpAemhDQY3
	 FKM8w+N1kExEV4R9x2dfZiVMayl7NunvT/t4dtLLplDSr+e9ky8PkVdzZ+cRNnID9tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IjHEhHYe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VTMTBCjC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F895606A32D
	for <virtio-comment@lists.linux.dev>; Fri, 18 Dec 2026 22:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F895606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IjHEhHYe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VTMTBCjC
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQZQS2144204
	for <virtio-comment@lists.linux.dev>; Fri, 18 Dec 2026 22:05:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HbNkisqXjvw
	jgGJX/QqzuFeEHr/TGFPoO57vgbMC+FA=; b=IjHEhHYeq4XiVoIocx31iocuD9X
	RwsP7J0PnP5Xe59siygTP+59B8i4nMlhOu8OQ09RftPSQyGgmH8kMrlEaQGa9RIu
	YiowBeEnOj9z8cqV2TYCEgLBBRwko08ZR2lOTgBsScZDPzceDH/v5L3HeTX2m63X
	01LWs4tE8q/NfCtuhC0VZb8WhSVWl6ahoqnR8Wq1QioeOXJrLXlWnokFI58HLAkJ
	LcIfIYsfGIWZCzFHN+7kJyYr2T3XHbmdRuZX9WUo9OO64DcHHZghh0KFlCfsEFhQ
	F1m7XQXuky4+nxyaTtIhQ6X8JZwsZNdJQTxnCK/epmNHpYefQ8K4Gy6kfzQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve19h6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Fri, 18 Dec 2026 22:05:33 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9493e89d4f9so411714485a.2
        for <virtio-comment@lists.linux.dev>; Fri, 18 Dec 2026 14:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797631532; x=1798236332; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HbNkisqXjvwjgGJX/QqzuFeEHr/TGFPoO57vgbMC+FA=;
        b=VTMTBCjCYKcd+YJu3pg0oJ1QMd+qzULZVxHesXx/hqOLH3LsZE6X8rPp+S2swL36m3
         AMFC1iO8hTFFKeuOQyleaayJYqVb0Cyzxcb9RfezxyRzKuKt8MgxKqjB3l+nM34Qjml+
         pvoGFp6A6wsru9AO37B+XAXMlhOW0PbfNpu6TrvNcqXbmiRA5x9WH0KvTJ7PL3FQd0Up
         a2SGUHx1tOE3qwB3CJBZCuIJumXxCZiFXgDV+/fD0y8lJ+aFgGnlqMACtq49d82knhni
         JBx2DLBhuGwHzaVaoGyLajXoQX5hFAX8NSwvClPZx4UFj9PDsfOPJkN+jym00jSRSLSi
         3LyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797631532; x=1798236332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HbNkisqXjvwjgGJX/QqzuFeEHr/TGFPoO57vgbMC+FA=;
        b=SdKQ94KJHSP41re7v3NugFn0vVZxuYQrQgOqEiEuwyeaOfRvjJcszTJoKcht9d9Yqx
         Ufh90Feg1xtwluoCLq5+jHV97VMBT0qjcMB0PXj15uvF+h2BeBqXR7o5IJ5CwljrQh8O
         Rg38A9Da8K420d2FXM0xS1FLGSl0Vob5sGPTbeo+3heNevLTSJFgSP3qh4rXzxsQABkM
         4AWnxSnSyiF1JmknokaD9zH1gznLGZ7BF7XNqPjX+YtPnmBBnG+aG/4oiLRdTlFG5cVX
         /921Z7KCEvXP9syHqv1OLBmMqh/tyWX5ikUDiBEjkBMuV3AY0yhjpN3rnDWa7CuJf60E
         hwow==
X-Gm-Message-State: AB4q+uHVY8zVcD16kJfTLFcNy+MQjci4EcgKl9X9r0x8h7hwTfGxLwuj
	Euelu2CxMverYsfptsGJb6HM6p28AaAifhui5fiymrMmpIixLTAL/TBBGRyU1a9mRR0QSQITTTr
	jriPtQ9jq94k85SWTGso4d2eRJrQuyZ6akhdHbTWShMSOlMegF472Ukal6rRXprE4gBT3r4Kb1g
	cOQQ==
X-Gm-Gg: AZFdTZetptWgZl4k27odcv0yVRYB4/emPDfv6j5X/o0bmWnhuQdOjYDQZJZIPPklYpc
	nAQU7jaA2Ab2CYhYK3YeecZvvnRB0cnJToDLGV9UtMcB8w0nJOflVtmY+b/FQ0JkGEKYx618k5X
	EXGMRLyySX4DIbN5s/C+ktC4U8Rmal1SVPVyrRNqj7KQVZbxIoVq/BIPL5NAKRzzPWLicAVhr7K
	7P4+sVqd711OTMy3RptbOowmHHR1Cg9PZhglSUh/7m9viAmMNe0o/VYCI/RXi2ZORR5zMMYTgl5
	sIu2ZwwZM5sardkorTgDLtlAT416GClqCwiYVqjFQPy1mRZIf9+ba53LgB7WeUtkh3Y6y8pjpYJ
	o/EwTTlK+1bNmHGbyOz/Fk55v1lqrLsq4WD1MX60IaFd7OE5kCGwhIvcJpz+oL/2ULje8XBCkTk
	d08NFI1v3ednBsAGc=
X-Received: by 2002:a05:620a:a903:b0:94f:2cf:74f1 with SMTP id af79cd13be357-94f11d04f2dmr1054252785a.25.1797631532512;
        Fri, 18 Dec 2026 14:05:32 -0800 (PST)
X-Received: by 2002:a05:620a:a903:b0:94f:2cf:74f1 with SMTP id af79cd13be357-94f11d04f2dmr1054248885a.25.1797631532033;
        Fri, 18 Dec 2026 14:05:32 -0800 (PST)
Received: from QCOM-LDTZRie9bq.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aecf5dsm68026435e9.5.2026.12.18.14.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:05:30 -0800 (PST)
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
Subject: [PATCH v2 1/3] content: Reserve ID 52 for unspecified/experimental devices
Date: Fri, 18 Dec 2026 23:05:23 +0100
Message-ID: <20261218220525.18995-2-peter.hilber@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218220525.18995-1-peter.hilber@oss.qualcomm.com>
References: <20261218220525.18995-1-peter.hilber@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25ae2d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=TuN0PnN60frVqPmgTlEA:9
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: 0Gp0wkfdD6VB457Ql5WPuu1GGAUk0JsV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA4NyBTYWx0ZWRfXw9FWyB09S43c
 J9k22HIr0XBSMS1RD2QgG9Z8YyalkmZOOZdU1I3x7Ar7/LqXY5Xl6uBa5unllXgdE5iPL2EOJ/6
 aBGv6PIooDBGjfeNEsEkJxUCR2qbTGfbCX7+Dc0wI5g6untagfkl1m3y4i5XQVCiygat5M0HARk
 gl8Wafi4aurMq7TSb2u7UbwyYo0UaYxNFJijLsqF+/MjnOPBghq3uqV1fzcMODHEfunZGxtRlVQ
 ueJmkekmz4PYoYovvmdzIM5VK1kt0lv2f1yqahTR5x3+OqCg3mX2iReMjv5UJjCnOgCo8NpP6I/
 pW6f/BTTBr4V2cyIMGiF4kKwR7RyxbPQ9Fm5CSdJ8yZXewnd4vZ8yB+C8D6uoEIMX2ZdJJ7OlIy
 kl52rYtF5Xbq2I4bjR97ICEe1AapMixdrm7T9Y3Gl1YAhInyg8qaXXdZC01QHBwyTNdCtA8Gilb
 BSY96Pv3mOo4boHCzeg==
X-Proofpoint-ORIG-GUID: 0Gp0wkfdD6VB457Ql5WPuu1GGAUk0JsV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA4NyBTYWx0ZWRfX5ujQkwxJ29ZM
 OyvH0eI/AqcCQLbpbW38QXfJu8lmxyPludjiA3XVWc80u4kZh6nSOpIZsj/mXHQ637AOFV0OA6w
 1x5m2gfH4aLIJ1UQHmDZCowA6BOdSgc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180087

Reserve a single device ID for devices which are not defined by the
Virtio specification, including experimental devices.

Unspecified devices use generic Virtio functionality, such as
virtqueues, transports and feature negotiation, without being defined by
the specification. With the shared device ID, such devices neither use
unassigned IDs nor need an ID reserved for each of them.

The Linux DCP display driver series is planned as the first user of
this device ID:

https://lore.kernel.org/all/20261126-jshekhar-v3-dcp-v3-0-f1e9d7505039@oss.qualcomm.com/

Suggested-by: Demi Marie Obenour <demiobenour@gmail.com>
Signed-off-by: Peter Hilber <peter.hilber@oss.qualcomm.com>
---
 content.tex | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/content.tex b/content.tex
index 243ce2dde36b..9a9751d08ebd 100644
--- a/content.tex
+++ b/content.tex
@@ -805,6 +805,8 @@ \chapter{Device Types}\label{sec:Device Types}
 \hline
 50         &   Video encoder/decoder device \\
 \hline
+52         &   Unspecified/experimental device \\
+\hline
 \end{longtable}
 
 Some of the devices above are unspecified by this document,
-- 
2.53.0

