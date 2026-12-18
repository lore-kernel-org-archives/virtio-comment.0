Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631537;
	b=3XlgZTjChm3l9UIX1bNL7vVTAADOnLtw+cs3nv4qbphlOrssXzzCOoMkCaBUNTRM4kvK
	 wRiITMose5aGDqHdiaMuNuAslevFhieKnNlXP8I11ULeOfPvvoHehB+G9wUO7XqtS4yaZ
	 y2w0Tk8pkcPzMjQJoGh4z4kDMmhzGLCHcE8/zHzFsvOiVlPB66ri6JDkmFuBXTUx/0J35
	 7rUvyLz4cXCK1AYxWBk0I5oZ6UDZqP5Qz6YPI2aKytHKc8oh2QMQoZM3dizHrNXmTEMzL
	 HGJ5XWc+p920BlHWTAVN7I0ONml94d1G4vVTrvMwaFDWwX777XXYPUbVFnBNEve39PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631537;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X9wsj3eNOkTimkk6wKGoOxZjdJhBRmeFvbZO2Yw+s2E=;
	b=E9xodk3pIOjSM/3Zu19HsxFKDSMnCPPgOoysbbmRKXFtzOD3/r/Au1ILBzFBiw9lWCUH
	 0o0NHIaxBzpDWVXAbzYfC0w/ar3KncDC90dLjpQ69Gs7QDqp0APNx6srKxxtuioMzcJrn
	 itZNC5UiN0srwSFLAXFO0OdU6SQv2Mn9VLO4QQVntAY4c0bt+gNUAQos9+asMoKIrS0ho
	 WklDZuTm674dGcRyXOa88xrv+EXvySo9rHQyawMQ7LCyM5ENLSi+84zS80Tmff17IP/rg
	 oeF/O4DWRa1vNJaLjO9gy35GrW9mFFiOVLcnWhlhD33MbYPcLmJHD1cDzvZIZYizN1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pUVzHRtZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d2ptUuYB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A341D606A32E
	for <virtio-comment@lists.linux.dev>; Fri, 18 Dec 2026 22:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A341D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pUVzHRtZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d2ptUuYB
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQWc5331576
	for <virtio-comment@lists.linux.dev>; Fri, 18 Dec 2026 22:05:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=X9wsj3eNOkT
	imkk6wKGoOxZjdJhBRmeFvbZO2Yw+s2E=; b=pUVzHRtZQHv7RoxRQ3Cg2WlV4Yh
	ixHTNpgR2xeoktm+pXEZjarOeuf7jRcGq+uQW6lFVYnNNYfYSNwUvm9RgmMOdJvp
	GxiCKoipsolwWojvQEXYJvGWIAjuq+fUrKm6OUEhB7xAM/Mu4GIg/kHZSpR/OjSO
	p6qiHVG57ULb5H/tL5LcqsRptC/dNQULi22Sx93YNtpDDX+5PULs4SqJI9/JmEH4
	C2HgTagulPiIZ2kGhE2M6yCrKmFn8Ev9G4qnTjSpEYoHyrIeArNoC2I1v2XIvG9E
	JAjoXpUWmgoHWjd5Sj4bTarasM/a005Fl3fsT0SuuuqHKIF01jBkwxKWLgA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbk1e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Fri, 18 Dec 2026 22:05:35 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844cb60so206703685a.0
        for <virtio-comment@lists.linux.dev>; Fri, 18 Dec 2026 14:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797631535; x=1798236335; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X9wsj3eNOkTimkk6wKGoOxZjdJhBRmeFvbZO2Yw+s2E=;
        b=d2ptUuYBLACN/zKl7YHuDq5jAR4jFOf+nCtMk1Fissq2zjwLgvn9CP9QVAfQDg+f9R
         8bXasB4kxJX2gZrozwUOrzX8gdZc3Oc6xPjBJnwjgx6ItrR6RSmwgydOnYFgDb2H0yv0
         /MfHsQZyR4g4uC6zhk5NN6E9tdOgWx2a/OhU39QzK+abO7d+VbxM7XGjYxCagWJ6gJLk
         pvsYhR+2xUdI5LbWJsO3o0lMV/67d3qgxEpN31r7Pi9AZvm23OBEvvyhyomauhH5usyW
         CI1o9E0vSFTbpt/+T6nG9qvLL9MNp17ud91FLpfnOnvVhHP4iISX3ngEHf88KadYaOxN
         NTFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797631535; x=1798236335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X9wsj3eNOkTimkk6wKGoOxZjdJhBRmeFvbZO2Yw+s2E=;
        b=Nn2kNjHDyxrWSesApthD5TwyEC1j4yhrwDpwBVkxTmxleNrfXLuWoq5dN7ouyiqE8l
         Cc5lbvn208RNwtJxjFyuWBw2YHtNRJmh+Oy3uowyCyE+VmR2x7hqqZ3GFSUmCBIoxlZP
         EwYgW2XPYQ5EfkFyjIQ3DdNLjBoLqqLfO3lBg4+YMY7yJ4v5vDY9LXl49sLyWnORrt+a
         Ds8scQPTFdizq3bwPOa/40YK1U/S9gbCCiJ9coDh2PwOiyfNkRa+Z1BCM5CKUHM2X7S0
         sTJaJO2OsUdZC90ciNrveLJA9v2Z11pVSreMkTaQF/XqQrxobjborMJznVm1Ww50+RTC
         fG1g==
X-Gm-Message-State: AB4q+uE/wONyWjmFnURSel8eHBAS5hgzE/KDFiv91Hyb9s5+hQvxrkTK
	SW9cbfhjovSkfMrOaO4fEry7cMcp52InglHjzhN2L9PX2fIRaPbzvrpbL029h56tyz7jL2zaDPk
	JDQ6RSAKkmTVn43UdBRo8G7N8EtiypVncLIeiPGfx26QmSzXp0rA4FnSA3jzihVPHEHzUNotHgT
	au6g==
X-Gm-Gg: AZFdTZe+hcyM3M5h45QjCaTeCpJ1vBeWG0imUwhfjfsMXHaDWPty1Z2aS4bQAFbGG+O
	B1GvblAfcKck2r6xYisbhAUabHLc8YvfQQq+66hOJ8sEbvZtJGiNCtYKbQunl4O5c34+hMirlaM
	nRXhCPMXBec8vponUKusrdcQZIuX5FgNKCymfA/uTJr39RSd9Oy4ukssjgm0r/I0hlI+0gF1IRq
	jJjNhlZeCVLm0zkS++2hMab9gUnnylVtI2vWNDZdDGxk8xaJBxTgde18fT2TlGhYFMhAbe4LC6g
	CIkikkndlOcgyesnvu5uteOCfGpvfk2GH/MloWRfwWxIHWXqhP2W5fUxuxoTzURrKHJXPIdO86W
	PrkqpOFA25ngFKmaGRzOI6Em5CG7DUjZJU98zeI80mBe0Tw4Z+IC5S1ebASFpAb/t3o/4F0SqvZ
	eP6uUXsgk1lmhMndY=
X-Received: by 2002:a05:620a:4621:b0:94a:7620:2b7d with SMTP id af79cd13be357-9515ca08759mr280793885a.33.1797631534872;
        Fri, 18 Dec 2026 14:05:34 -0800 (PST)
X-Received: by 2002:a05:620a:4621:b0:94a:7620:2b7d with SMTP id af79cd13be357-9515ca08759mr280786785a.33.1797631534324;
        Fri, 18 Dec 2026 14:05:34 -0800 (PST)
Received: from QCOM-LDTZRie9bq.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aecf5dsm68026435e9.5.2026.12.18.14.05.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:05:33 -0800 (PST)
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
Subject: [PATCH v2 2/3] virtio-unspecified: Add device specification
Date: Fri, 18 Dec 2026 23:05:24 +0100
Message-ID: <20261218220525.18995-3-peter.hilber@oss.qualcomm.com>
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
X-Proofpoint-GUID: niynNmNuN-Pau1ScLnDUtU4jwAfXYoI-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA4OCBTYWx0ZWRfX8kRjyPTVzMjk
 RSXWp6Cp5LQbe0TNADxwJ4Eq2C8QvPbDy+0dRrEAoyxtsuXnStnDCdIdCC9ko+N20RGLB/yp6oo
 jbLHFVJvOyoC60Bt4EkVkP+WfiE+6jI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA4OCBTYWx0ZWRfX4Ge+PL9vhY15
 OxZC9g19kg1FJiY2kLCvWy9JwqNkPDPLjT21Oj9HhvYxSVUrgUn72Lbd/qsZnVv50m0IH9GoIKi
 BN4VfFfwLeFCBfJ0XwNDQh5ofLrKAvczALPKQ0TjfEIcm+xz6oaVZ4LDQBJuML9Znh8bOgyNvJg
 ZcGN0Lnmggb3gtj5OxqEZXHOhdmhLIOefsPBQXScJPmSUqchAJkZ1aQ2kxN4ffDuFEpB5gaxU2K
 h/Bo624V7AxLSPla/bvLshLrEqhWfHq45FJnYqc5xCAxsyzJKyYtGUK6efas6EIxqpK+/n0bKoy
 c8inZmk9iP0UyWSuK+cWgoJ9SnGYnsbZt7p5fpXe+c7Y0ZmgT9M/N6nQDZJAxLJrs5N5BMkbN46
 4titRXqfrtwKJBqlv2RgrYb+VGWA5vOtzfNWrOZ6amDJGMwHTHBKHgzoOIC7i/Wh4ijh1t0S8Tw
 toaXJMkpKKaXE2cTn8w==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25ae2f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=KKAkSRfTAAAA:8
 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8 a=Y8j435diEK82BAxdwKUA:9
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: niynNmNuN-Pau1ScLnDUtU4jwAfXYoI-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180088

The device ID alone does not identify the interface of an
unspecified/experimental device. A driver which is selected based on
the device ID alone could drive a device of another vendor, or another
device of the same vendor.

Require that the driver identify an unspecified/experimental device by
platform-specific means before setting DRIVER, so that setting DRIVER
indicates that a matching driver was found. Leave driver binding to the
platform. The device-specific interface is outside the scope of the
specification.

The PCI and MMIO transports already provide a Subsystem Vendor ID.
Recommend that the driver use the Subsystem Vendor ID as part of
identifying the device. Forbid the generic Subsystem Vendor ID 0x1AF4 to
facilitate coexistence of drivers.

Suggested-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Suggested-by: Michael S. Tsirkin <mst@redhat.com>
Signed-off-by: Peter Hilber <peter.hilber@oss.qualcomm.com>
---
 conformance.tex                               | 12 ++++--
 content.tex                                   |  1 +
 device-types/unspecified/description.tex      | 38 +++++++++++++++++++
 .../unspecified/device-conformance.tex        |  7 ++++
 .../unspecified/driver-conformance.tex        |  7 ++++
 5 files changed, 61 insertions(+), 4 deletions(-)
 create mode 100644 device-types/unspecified/description.tex
 create mode 100644 device-types/unspecified/device-conformance.tex
 create mode 100644 device-types/unspecified/driver-conformance.tex

diff --git a/conformance.tex b/conformance.tex
index 9af31e2c0ff6..5df92e340dc8 100644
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
+\ref{sec:Conformance / Driver Conformance / Unspecified/Experimental Driver Conformance}.
 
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
+\ref{sec:Conformance / Device Conformance / Unspecified/Experimental Device Conformance}.
 
     \item Clause \ref{sec:Conformance / Legacy Interface: Transitional Device and Transitional Driver Conformance}.
   \end{itemize}
@@ -170,6 +172,7 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
 \input{device-types/spi/driver-conformance.tex}
 \input{device-types/media/driver-conformance.tex}
 \input{device-types/rtc/driver-conformance.tex}
+\input{device-types/unspecified/driver-conformance.tex}
 
 \conformance{\section}{Device Conformance}\label{sec:Conformance / Device Conformance}
 
@@ -264,6 +267,7 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
 \input{device-types/spi/device-conformance.tex}
 \input{device-types/media/device-conformance.tex}
 \input{device-types/rtc/device-conformance.tex}
+\input{device-types/unspecified/device-conformance.tex}
 
 \conformance{\section}{Legacy Interface: Transitional Device and Transitional Driver Conformance}\label{sec:Conformance / Legacy Interface: Transitional Device and Transitional Driver Conformance}
 A conformant implementation MUST be either transitional or
diff --git a/content.tex b/content.tex
index 9a9751d08ebd..5be7c024fde8 100644
--- a/content.tex
+++ b/content.tex
@@ -839,6 +839,7 @@ \chapter{Device Types}\label{sec:Device Types}
 \input{device-types/spi/description.tex}
 \input{device-types/media/description.tex}
 \input{device-types/rtc/description.tex}
+\input{device-types/unspecified/description.tex}
 
 \chapter{Reserved Feature Bits}\label{sec:Reserved Feature Bits}
 
diff --git a/device-types/unspecified/description.tex b/device-types/unspecified/description.tex
new file mode 100644
index 000000000000..62395bb4b4dd
--- /dev/null
+++ b/device-types/unspecified/description.tex
@@ -0,0 +1,38 @@
+\section{Unspecified/Experimental Device}\label{sec:Device Types / Unspecified/Experimental Device}
+
+The unspecified/experimental device ID is shared by devices whose
+device-specific interface is not defined by this specification.
+
+\subsection{Device ID}\label{sec:Device Types / Unspecified/Experimental Device / Device ID}
+
+52
+
+\subsection{Device Initialization}\label{sec:Device Types / Unspecified/Experimental Device / Device Initialization}
+
+The device ID alone does not identify the interface of an
+unspecified/experimental device. Therefore, the device ID alone is not
+sufficient to select a driver. Instead, the driver identifies the device
+by platform-specific means before setting the DRIVER status bit.
+
+For the Virtio Over PCI Bus and Virtio Over MMIO transports, the
+identification normally includes the Subsystem Vendor ID.
+
+\drivernormative{\subsubsection}{Device Initialization}{Device Types / Unspecified/Experimental Device / Device Initialization}
+
+The driver MUST NOT set the DRIVER status bit unless the driver has
+identified the device, by platform-specific means, as a device which the
+driver supports.
+
+For the Virtio Over PCI Bus and Virtio Over MMIO transports, the driver
+MUST NOT set the DRIVER status bit if the Subsystem Vendor ID of the
+device is 0x1AF4.
+
+For the Virtio Over PCI Bus and Virtio Over MMIO transports, the driver
+SHOULD NOT set the DRIVER status bit unless the driver has matched the
+Subsystem Vendor ID against a known value as part of identifying the
+device.
+
+\devicenormative{\subsubsection}{Device Initialization}{Device Types / Unspecified/Experimental Device / Device Initialization}
+
+For the Virtio Over PCI Bus and Virtio Over MMIO transports, the
+Subsystem Vendor ID of the device MUST NOT be 0x1AF4.
diff --git a/device-types/unspecified/device-conformance.tex b/device-types/unspecified/device-conformance.tex
new file mode 100644
index 000000000000..802d193b26e7
--- /dev/null
+++ b/device-types/unspecified/device-conformance.tex
@@ -0,0 +1,7 @@
+\conformance{\subsection}{Unspecified/Experimental Device Conformance}\label{sec:Conformance / Device Conformance / Unspecified/Experimental Device Conformance}
+
+An unspecified/experimental device MUST conform to the following normative statements:
+
+\begin{itemize}
+\item \ref{devicenormative:Device Types / Unspecified/Experimental Device / Device Initialization}
+\end{itemize}
diff --git a/device-types/unspecified/driver-conformance.tex b/device-types/unspecified/driver-conformance.tex
new file mode 100644
index 000000000000..ca6d86ba2529
--- /dev/null
+++ b/device-types/unspecified/driver-conformance.tex
@@ -0,0 +1,7 @@
+\conformance{\subsection}{Unspecified/Experimental Driver Conformance}\label{sec:Conformance / Driver Conformance / Unspecified/Experimental Driver Conformance}
+
+A driver for the unspecified/experimental device MUST conform to the following normative statements:
+
+\begin{itemize}
+\item \ref{drivernormative:Device Types / Unspecified/Experimental Device / Device Initialization}
+\end{itemize}
-- 
2.53.0

