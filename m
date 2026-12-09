Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813270;
	b=D22igZlv5CfzKxbhPhw7baruK3VDL2Ej7k0548yDVt6z4sGYcw0OCkKZZdj0P12rMzyb
	 nRx0MUhh6vpunOkCgn4NrllxoFm5MUts+24UcBU+dI1dtnbRiRnomxQO9zc4fF1rk9JRF
	 ibO2T05rQRM8BHOiC5Qtqka4LtVTRljqyyzR0v0/rGiAh/mLk0shzplMj4/+JludG+Bh7
	 eOgNX7OtcRek/UpPwM4dKqqcspENK24YQpDF2f8ZHll1X2lOWSIqDwLLfdCo9XLcvq327
	 Oxk8Wx6eoIyKePR0GiGpHCRTTY1QYnlLQrzHYkmrJp4IfnENzgRRG4nA2Uvj9n1AfNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813270;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QX7KcgdX5v5aJ8Fc1a7414wuTnZAiGM90NesJ5gV81Y=;
	b=ZSPdC70bemQ5U/IYoobZ+2oGPhGRxm5Xly+OhxlNNla2IMGlxMNV+BUoqLGfTUb00fVq
	 r3f8oCqAFb2eS3VNuehffSsa1flxrwAOs3QWak9yinKkI6543PBXMYrIq6re4LlE0X2XN
	 mQ3Kiyj2V6VPzTflqrN+HK85/24AWDC+gz/s21T39c4D/tiwrNlKlbtcO5z4QELukTDs6
	 SbHfYtEtAcyCOmoPIUEoNZygBkaunG29o4CgxHwLVSzTTIQWBK9vbed6IWMeRKzp7nrpw
	 QpBtwsKJCbK05ujdMNt2YwhSbPf33iH8fIRGtR4ggTBIWAh3WlAfKqTxSpPNc5JpSKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kC86cG5L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WbFQaCv2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A08606A31D
	for <virtio-comment@lists.linux.dev>; Wed,  9 Dec 2026 10:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kC86cG5L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WbFQaCv2
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASZQX1407364
	for <virtio-comment@lists.linux.dev>; Wed, 9 Dec 2026 10:47:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QX7KcgdX5v5
	aJ8Fc1a7414wuTnZAiGM90NesJ5gV81Y=; b=kC86cG5LjqYehCta1n7F0N+ekis
	MrPhlANVdpuv+cVXb+lnjlFadA7BAhKI7m5T3ZtErSngcADNXobtYVuflGjsExAF
	mYrWsKV7gGGwUpoWKNLSqjylOPhEs9B6Jj5pMUITTCXxJ/cbVQziZyACq8vPQ19W
	m1jGGoyAEwoIXtoAWLZGd2Ql1kMX6v7zPPk/tT/zqxldvEdvCdgZBUAuTF8tW3hc
	qpQIN/9hVWJ/58krVyh/6RJtOTaE4QVm04TxYeDkRTzbnaPybj10GwjohKVzAN5G
	8RWSe7nCjfnYkVyzz4yAargvmTG7dVxhnzwZHwnwKmuIIBBFhcl9F9Lo24g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresb168-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Wed, 09 Dec 2026 10:47:48 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e521df962so11272551cf.1
        for <virtio-comment@lists.linux.dev>; Wed, 09 Dec 2026 02:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796813268; x=1797418068; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QX7KcgdX5v5aJ8Fc1a7414wuTnZAiGM90NesJ5gV81Y=;
        b=WbFQaCv22fVKT+DAoJblO1e3cwavJCQv2Q2rj4N0bRh6t4WRjhuyx5WAnO6KtrxwIW
         q1WhvD72lUR9Whg9VYcKuT6eqvn1lhlhxN7EFlOmOZmdn4Y9vTKo3cwPDbwiNrdUzR04
         3ifx1gcLZZJcKwBAHue5yF76Z8WX8W4yWVCg8LpegNpvcWle6x7Yj96ntUQOmKgvfmWc
         KNN4v0K/7ubRqRdoWa6UTy5dPQo2fjzVNM4UoQ7bPdIl5DHkoLO604Yn0Fe0x05hIm3J
         tT4RPlp6Szi6CPZ1VOoI8GoMG63keqhzQaKh18lY9Ktd1Zkc5v4JQx+d3ML7y4WZVUzJ
         z3kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813268; x=1797418068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QX7KcgdX5v5aJ8Fc1a7414wuTnZAiGM90NesJ5gV81Y=;
        b=UbSDjtrds+yquX9Uki/QFqBnxkj0WkdN6L3H8aq3e20QpB9DSuq5PAY5vPfOvZHlev
         4uBc6RjKWHRYN30q4wbAPAj8YjI3TNlRvV7hkxHzvhjJM0qKfewjHC4W4QdbzJHUBHB3
         roi5fy445x1NqUH21gtI/AIywPIrhmvNWo+4KYJ1qirBvj5WAYTl0pe0LilzBFpFYyoU
         uQK11QByoCG2PcTKnhIZ66pq4wItU/tVJObIEtTK5VouNvDg2dmZ6byhicVRJqVerJ4t
         CEk4+uKE2W5xIc1941Sfj0rKwIA2V6f0qh1UibY/p2r0hr6SqrOrntGuWjHhK7S6OIrB
         1Pig==
X-Gm-Message-State: APuU4Z+JY9NnWuYQ6CxWyIgTlSNtEh/9bzpcGyrIMRheobUGAZU2TB/Y
	Q0pwKqJGL3Qypo+587UfgYszwIsOR4N+M/7Qc9gAoO4+egGBJBo2/BfZY03x+US85V29TzcbsAd
	iitFafrIp9OuX6HF/oi+fV9tzlPjzvBVJxk8e9xvHnKPGmpG7eXlEdPTWGYZfqXkeKjV9xRymBB
	nrng==
X-Gm-Gg: AZFdTZcTtah8fOqPF5G+Q4EB+oaauiNPGpmQWP1P7RcURsZPaQ+gfpaTSk6nzt7Z4S9
	hmyaEyhmE7nrJs6YfanIsS3CRf9vlJMEj0n6m+6ASeo58DXBTF0rwobk+QpBCgMMzfKjisYY1k3
	+kI6C/jt0eBTn3z2YcOpdYNO4T2zH4qTAR2XeJf08mJuvx8c6K7/q6BpVsfxqCP+aELit8oXKYK
	WOo0s2dEYJZKAPAu9ZBExStc9fNeVn/s2ziWMRnpueX+lMRRmBRlBhROIAAyJKDUS+id8ay0scb
	BeXrbyffsEFNxjcPLkab8dUEgWCA7Erc4RxiXZrw0vrqjs/DTuf7EaqtVQ6YEPAYPSYuY6fj8Sa
	TqD3/jNlt0x03sqLIY4VEqlUDIchFC1kDomIhjiRVOt4vWTKHravxn5ojIV2cHkzYy0n9c0Fccb
	X2u3ut
X-Received: by 2002:a05:622a:190e:b0:55d:846e:5bf5 with SMTP id d75a77b69052e-55e7da25454mr29073741cf.38.1796813267641;
        Wed, 09 Dec 2026 02:47:47 -0800 (PST)
X-Received: by 2002:a05:622a:190e:b0:55d:846e:5bf5 with SMTP id d75a77b69052e-55e7da25454mr29073421cf.38.1796813267110;
        Wed, 09 Dec 2026 02:47:47 -0800 (PST)
Received: from QCOM-LDTZRie9bq.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11da3e85sm37497055e9.9.2026.12.09.02.47.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:47:46 -0800 (PST)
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
Subject: [PATCH 2/2] virtio-vendor: Add device specification
Date: Wed,  9 Dec 2026 11:47:07 +0100
Message-ID: <20261209104707.5845-3-peter.hilber@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX0pkmZ86Mh1yQ
 fCSWFPPS6ZSOQZ5FFCgwclqgMrHCsTUO4r9vocz7VZWRsoVj/JoFRNZIVdfMoE5kU+79FpqTInc
 wzob8nIsot4u8BXrHISO00nOA5ZbJSo=
X-Proofpoint-ORIG-GUID: SLL2IYCZ2zTdX0h77LpTNqf65Q9Gjy-P
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b1931d4 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=KKAkSRfTAAAA:8
 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8 a=AHC8O3fH5-5a4wFNYLcA:9
 a=dawVfQjAaf238kedN5IG:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX0XL++51FGL9X
 YXn83GQnvQ4CHoVtwmGXoxP5Xa1gYJBoCtagEXnxLPhcxd4VbaM/npKkS2HOIZ3VigJOimHuwmb
 wseV8kGVj+4ZLlxc0hSkJpN2ZhtmqoJlluu2aeVmCNiI4VoyOmIXXfx64CFjA36OXiW7Mpi2GpO
 Ao+v5L6SwXOqszWL7LJR6vTTzXzf6aIF7pumozPNZDKgIepPnxFIQ7BiFS3cHVgdu7BSMsBZ8Ze
 edPqnKCHvRotBGPyE8uR3ZQjDzpLESXmcDUB1jXZy9++WNN7dVn+Hjj7EwFyAKIrrJGHB61RJ5q
 yapqyCKceXT6NHxtk89rex/liIKa5bnoevgS4nu5rrRwOloMUBOg1BIXJjrB7CIkRpnsUUfKVRk
 vdw9PrUtC6j2xTsBh7wSN08Elw3Beie3dh9EArkuQIA2tA22fuv+WPAjYiexrwCs2EK8C0tCRVq
 7Yaj2Ro66y52IDOjBbw==
X-Proofpoint-GUID: SLL2IYCZ2zTdX0h77LpTNqf65Q9Gjy-P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090039

The device ID alone does not identify the interface of a vendor-specific
device. A driver which is selected based on the device ID alone could
drive a device of another vendor, or another device of the same vendor.

Require that the driver identify a vendor-specific device by
platform-specific means before setting FEATURES_OK. Leave driver
binding to the platform. Leave the device-specific interface to the
vendor.

Suggested-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Suggested-by: Michael S. Tsirkin <mst@redhat.com>
Signed-off-by: Peter Hilber <peter.hilber@oss.qualcomm.com>
---
 conformance.tex                            | 12 ++++++++----
 content.tex                                |  1 +
 device-types/vendor/description.tex        | 21 +++++++++++++++++++++
 device-types/vendor/device-conformance.tex |  4 ++++
 device-types/vendor/driver-conformance.tex |  7 +++++++
 5 files changed, 41 insertions(+), 4 deletions(-)
 create mode 100644 device-types/vendor/description.tex
 create mode 100644 device-types/vendor/device-conformance.tex
 create mode 100644 device-types/vendor/driver-conformance.tex

diff --git a/conformance.tex b/conformance.tex
index 9af31e2c0ff6..8166d8cd072b 100644
--- a/conformance.tex
+++ b/conformance.tex
@@ -37,8 +37,9 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
 \ref{sec:Conformance / Driver Conformance / PMEM Driver Conformance},
 \ref{sec:Conformance / Driver Conformance / CAN Driver Conformance},
 \ref{sec:Conformance / Driver Conformance / SPI Controller Driver Conformance},
-\ref{sec:Conformance / Driver Conformance / Media Driver Conformance} or
-\ref{sec:Conformance / Driver Conformance / RTC Driver Conformance}.
+\ref{sec:Conformance / Driver Conformance / Media Driver Conformance},
+\ref{sec:Conformance / Driver Conformance / RTC Driver Conformance} or
+\ref{sec:Conformance / Driver Conformance / Vendor-Specific Driver Conformance}.
 
     \item Clause \ref{sec:Conformance / Legacy Interface: Transitional Device and Transitional Driver Conformance}.
   \end{itemize}
@@ -68,8 +69,9 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
 \ref{sec:Conformance / Device Conformance / PMEM Device Conformance},
 \ref{sec:Conformance / Device Conformance / CAN Device Conformance},
 \ref{sec:Conformance / Device Conformance / SPI Controller Device Conformance},
-\ref{sec:Conformance / Device Conformance / Media Device Conformance} or
-\ref{sec:Conformance / Device Conformance / RTC Device Conformance}.
+\ref{sec:Conformance / Device Conformance / Media Device Conformance},
+\ref{sec:Conformance / Device Conformance / RTC Device Conformance} or
+\ref{sec:Conformance / Device Conformance / Vendor-Specific Device Conformance}.
 
     \item Clause \ref{sec:Conformance / Legacy Interface: Transitional Device and Transitional Driver Conformance}.
   \end{itemize}
@@ -170,6 +172,7 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
 \input{device-types/spi/driver-conformance.tex}
 \input{device-types/media/driver-conformance.tex}
 \input{device-types/rtc/driver-conformance.tex}
+\input{device-types/vendor/driver-conformance.tex}
 
 \conformance{\section}{Device Conformance}\label{sec:Conformance / Device Conformance}
 
@@ -264,6 +267,7 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
 \input{device-types/spi/device-conformance.tex}
 \input{device-types/media/device-conformance.tex}
 \input{device-types/rtc/device-conformance.tex}
+\input{device-types/vendor/device-conformance.tex}
 
 \conformance{\section}{Legacy Interface: Transitional Device and Transitional Driver Conformance}\label{sec:Conformance / Legacy Interface: Transitional Device and Transitional Driver Conformance}
 A conformant implementation MUST be either transitional or
diff --git a/content.tex b/content.tex
index f962a6a2c4d2..c3bc3f9c5ef3 100644
--- a/content.tex
+++ b/content.tex
@@ -839,6 +839,7 @@ \chapter{Device Types}\label{sec:Device Types}
 \input{device-types/spi/description.tex}
 \input{device-types/media/description.tex}
 \input{device-types/rtc/description.tex}
+\input{device-types/vendor/description.tex}
 
 \chapter{Reserved Feature Bits}\label{sec:Reserved Feature Bits}
 
diff --git a/device-types/vendor/description.tex b/device-types/vendor/description.tex
new file mode 100644
index 000000000000..9a37391ce58f
--- /dev/null
+++ b/device-types/vendor/description.tex
@@ -0,0 +1,21 @@
+\section{Vendor-Specific Device}\label{sec:Device Types / Vendor-Specific Device}
+
+The vendor-specific device ID is shared by devices whose device-specific
+interface is not defined by this specification.
+
+\subsection{Device ID}\label{sec:Device Types / Vendor-Specific Device / Device ID}
+
+52
+
+\subsection{Device Initialization}\label{sec:Device Types / Vendor-Specific Device / Device Initialization}
+
+The device ID alone does not identify the interface of a vendor-specific
+device. Therefore, the device ID alone is not sufficient to select a
+driver. Instead, the driver identifies the device by platform-specific
+means before setting the FEATURES_OK status bit.
+
+\drivernormative{\subsubsection}{Device Initialization}{Device Types / Vendor-Specific Device / Device Initialization}
+
+The driver MUST NOT set the FEATURES_OK status bit unless the driver has
+identified the device, by platform-specific means, as a device which the
+driver supports.
diff --git a/device-types/vendor/device-conformance.tex b/device-types/vendor/device-conformance.tex
new file mode 100644
index 000000000000..97fb61f078f8
--- /dev/null
+++ b/device-types/vendor/device-conformance.tex
@@ -0,0 +1,4 @@
+\conformance{\subsection}{Vendor-Specific Device Conformance}\label{sec:Conformance / Device Conformance / Vendor-Specific Device Conformance}
+
+No normative statements apply specifically to the vendor-specific
+device.
diff --git a/device-types/vendor/driver-conformance.tex b/device-types/vendor/driver-conformance.tex
new file mode 100644
index 000000000000..c376a504f015
--- /dev/null
+++ b/device-types/vendor/driver-conformance.tex
@@ -0,0 +1,7 @@
+\conformance{\subsection}{Vendor-Specific Driver Conformance}\label{sec:Conformance / Driver Conformance / Vendor-Specific Driver Conformance}
+
+A driver for the vendor-specific device MUST conform to the following normative statements:
+
+\begin{itemize}
+\item \ref{drivernormative:Device Types / Vendor-Specific Device / Device Initialization}
+\end{itemize}
-- 
2.53.0

