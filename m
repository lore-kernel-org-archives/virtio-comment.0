Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139087;
	b=4B6WGaVFLGd9NUq7ytVRJdBzDZ1+IxxdLARKY9vEKUOXCGs7DLPwuV3lcrEhFJje/CGA
	 cvQ2vkCrAeoE9sdMNp4JA7frqXrcuRUzF06loBnlGevFvuqwXWEUPDQbBN33IadlVTDy4
	 pCJeqwLzqrXoRJzY1Nle0AUoLSfDKzDr4yQ2024h1bTdiuK8P1BtxKG0x7nxXbXpFf0+6
	 974mKfk2brcY529o6eFncwnepm5orCA+9Q2bW0EPaAkKbZT36rGK56hnTw+k+fNcVo8Wu
	 mHkisKwyKN3+td9tVMFGPJcXTY3/FOAkB0Q4YhtfLapeu2fgebguQENWT/hemW1AiCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139087;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v1Li5r666Rx+WSP2akG4SXXMqB8kXMc9sgbz2ipUVdo=;
	b=Iz2KyifdcAcBL+jbnMp63zJGTBVCYPWz/a2Qfe9lrllgx57ZZX9gtKl2TCHx2c0L0iA/
	 IuzORUXQhEb6rtbY1C/fqnrejf3K3S8uePudH7Mzlho2ZT3GccKdhmXkuz9Enll43Zog8
	 9lwxCPjyuPvwusG5zUjsUhww53gyW9U9crfoTgKdpHxwd+5qaEqZfI1oQ4Gn6oBrQXaoK
	 zPxbB5aR5o131/4Tv8UkapK951nCuiI4haGI6jDQlDH3I0Hkp+z+8adCWnRc9CFuBxN1C
	 HKXNuRGLDsftQkTq/rByl0PgebKOBDyMp5bSDYiAAzoWPuqZSX1D5ckkbCljDAgxBkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LXwmMTZc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EvzMdF8U;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB4E606A31A
	for <virtio-comment@lists.linux.dev>; Tue,  1 Dec 2026 15:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB4E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LXwmMTZc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EvzMdF8U
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6f6V2347371
	for <virtio-comment@lists.linux.dev>; Tue, 1 Dec 2026 15:31:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=v1Li5r666Rx
	+WSP2akG4SXXMqB8kXMc9sgbz2ipUVdo=; b=LXwmMTZcdT5O6J1+Z7BfREwsGjS
	XNTMAloWTBWQ8dtJwanD3GI5OHc2UDZfHRs6I51WyVJ2zCIOaBF2tBzYOaCpYns3
	lOWny/TJsX0RU74RY7kCUk8vZ+V0lMcNYTWO35CDq1k57v7nFSuMfumei87izCZl
	3Wq3Z6DNrOXVchSz/qVmNADZoHoI6MH8isumam6xv1YmB/IFXj/3JZrRX7/hTL25
	v81trsxyN2NPFT6QX0XyJ49CaPiqPBu0SbRV53FRNbpu580Cr51o1WhDqQuqtUSq
	vb5K4UG0AS6hOIJUO4LaMFUDTMrs0glG5ZhrfwoHScO5Vhd/zeYIwN7CMjA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadj41b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Tue, 01 Dec 2026 15:31:25 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5ece7f075c4so3341430e0c.2
        for <virtio-comment@lists.linux.dev>; Tue, 01 Dec 2026 07:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139084; x=1796743884; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v1Li5r666Rx+WSP2akG4SXXMqB8kXMc9sgbz2ipUVdo=;
        b=EvzMdF8U0GQYoUXP6tHAUs0e4OMEqihct2c9farn4ArVnhqDBObGTiCWn41logwK3r
         R4yC4+cVvahZHD+zeqeBB7tCOm77smmxyZ7zzdggGu3zDW9fNX+nEgRBRP3aH/OGDs2e
         spHK4M6Rmp6utKOFabomqHpXvdG3Kq+kmtt/932FmneQ/jvIPLPPlX5aqgX/JaQ3Yh9m
         +gEQl8UQdokL+NdPlVZnHFFvohdktdlUuavu3bfeZ+CXQwfXlduNBzWDIAchB2QucdDj
         IcERsSzFFDXl2yHlwUsCNlqNn6XkTCsWE+26dQjaCwyiB01oDVogdI2FqGQZKYuQ0dJE
         gfxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139084; x=1796743884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v1Li5r666Rx+WSP2akG4SXXMqB8kXMc9sgbz2ipUVdo=;
        b=U2sqO0wXTgwlvOiV6m28M8k9qMPJ7gELIC9qkK/kArdfd6ctaESAKzvngbv4FC07BM
         fJxjDa8r031wvrGrFpOI6mKo0nZ6Sii8khFkdCKX/+yDXTVs66jCTEYuj42kwCxZOFX4
         HHoUgyxpNhT0jNOCIy6V/bJXHS1s/hi8YFTe3tDHL07csWeomXZl3HzTVkBewnRVqOhz
         a/Nh2JubeSi4PRSk9GHb9zQXltZiW4UPQ7Z3KHHB/bbuQTPIJsFhzJPEmoz8xn+tFLHQ
         nksVs91uUijmOFS1n8z+baOqtaSDbPwRRmka3P6PkK7IKqMx9GSKNipf+AAgGP+X0/Wp
         JUpA==
X-Gm-Message-State: APuU4Z937CHd+pe8w85ro12xV3Le8Wzs+zrihn9qIcmfD0SKTCSnrfRD
	QGGa1XVkqr/fQP3Nm4wDZC1HG0DP3Rh3bns1fBXSlM/+wfeBCroelV1msA9RyDAJqdGMuLeczI0
	1kftkEG7FZ7pPkgtDoFbcJGxOFAbPUl6RkrHQbbavPE2cUlf2oRVl+TW2B5khUhFRBl2rikJU11
	4UmQ==
X-Gm-Gg: AZFdTZfTSE7ojyQbheIVN7Jvg1A5m+pL6eD3use+YCb8QeJLZeGF0od0WCOSyLWhHIo
	YDlmHUmMT8ouyM3DCspqLggZhUgAVs1WpcxJvyqHrin3gr/Io9NtCGCCazzQSjOStJYQV8Z3W+z
	oK5TJaMYlzg6ja/kYFqJczvQvZ8Lw1WXQ7bEZYdJ3DLTXYMq5umDXA7jczwlInLptgAdwwqdSjZ
	wFtz263oIoGFLnf0SMT0odlL6vTgiiEZpkqOVHKaxcfoTW0BW38k52JnK4GZ6/zpToxliEJql2N
	PrjFEIKV4xHyk0aRQ5rkfOoNpHWoNHo2KCerUS6APj9WvaCEi91RV8rPhrueM79PDEPR0/kLp5m
	GPH6GaWeZLGqCn4p8AcKS9YM/+UfX4jLyDO4ifvPRBqS08Wkoldlw5osJDP4lmPs+Zyw7UStCJL
	QqYPUa
X-Received: by 2002:a05:6123:10b:b0:5ea:c6c1:8dd4 with SMTP id 71dfb90a1353d-5ee8aea6de3mr23956254e0c.5.1796139082226;
        Tue, 01 Dec 2026 07:31:22 -0800 (PST)
X-Received: by 2002:a05:6123:10b:b0:5ea:c6c1:8dd4 with SMTP id 71dfb90a1353d-5ee8aea6de3mr23956029e0c.5.1796139079478;
        Tue, 01 Dec 2026 07:31:19 -0800 (PST)
Received: from QCOM-WFsSr66Fqw.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442995sm1079078555e9.2.2026.12.01.07.31.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:31:18 -0800 (PST)
From: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
To: virtio-comment@lists.linux.dev
Cc: Vasilii Ianikeev <vasilii.ianikeev@oss.qualcomm.com>,
        Igor Skalkin <igor.skalkin@oss.qualcomm.com>,
        Aiswarya Cyriac <aiswarya.cyriac@oss.qualcomm.com>,
        Trilok Soni <trilok.soni@oss.qualcomm.com>,
        Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
Subject: [RFC PATCH v3] virtio-usb: Add initial virtio-usb specification
Date: Tue,  1 Dec 2026 16:30:31 +0100
Message-ID: <20261201153031.1331-1-igor.skalkin@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260924154007.143927-1-igor.skalkin@oss.qualcomm.com>
References: <20260611130826.287372-1-vasilii.ianikeev@oss.qualcomm.com> <20260924154007.143927-1-igor.skalkin@oss.qualcomm.com>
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
X-Proofpoint-GUID: YOVdbVonrwn4Yewapzs9pSgVbPP-n_1J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX/2gPlo72iStl
 W5jH72BUBXr/RQ/2fhb1ykb2C3beSUqdLbDI7joGIl0ImJGfwnz0Qqe+ZccFyQxfDGGRki0j6Ya
 xTMxJuhlULaSoXBiJlwz6AfWOsYw6rPCVs0oqwyfZMj03AtKOFxeFErhYm7vgQ2YxJCMrf0Zh3Z
 d0XiTLpc4Stlkizu4RPEHy1IimjGZV1ofJikhEbc+YdfZF+HRQGYTJLFV9rkbCaf5tealSI9xL7
 jQat98GTwEM8G/YybB+GR0cwbCY3yac1QUyfjVEX4V8zj0lJoN2tFKjNmx9pCqVY4GftqxM5IOS
 wp1bITwXYoP62+P/DuDiZ8D5ATZ9E8IP9LucHCqlnR7WfzIog5+ZMcp6EoxUXoG47BRwpQ4bPvx
 NZo0lmEERCqo4Nou7IKuomb0qxqZGCJtL8jb+DEuAjHsGTRA++BuXdEoBYO6TOEGqGe6pBBwtfx
 0N+C8RlqnandvU+4AWg==
X-Proofpoint-ORIG-GUID: YOVdbVonrwn4Yewapzs9pSgVbPP-n_1J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX4WHLhkrdCVzd
 6FKcdChqf0NXwZLfl41EW7kmApfHXND3/ejIpF+nYE8bpmJBSMffcVDxOblq95N1fw1Ty5hvrZp
 4yi2oR1h3aeH9FyphaByexTrTtGBxeM=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ee84d cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=4ZDdAZLOAAAA:8
 a=G0XHSz-fAAAA:8 a=EUspDBNiAAAA:8 a=wrTZFAEGXE-qjxHRnzwA:9
 a=M1BGRm5taHpRkhjo:21 a=XD7yVLdPMpWraOa8Un9W:22 a=ms4y0dK72A0a-LjZ2Cu-:22
 a=9GzJQMQvVMogKS571uVa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

From: Vasilii Ianikeev <vasilii.ianikeev@oss.qualcomm.com>

This defines the virtio-usb device: a dual-role virtio device capable
of acting as a USB host controller, a USB device controller, or both
simultaneously with runtime role switching between the two on ports
that support it.

This revision reconciles the specification with the protocol details
that were clarified while implementing and testing a Linux driver
against two device backends: a proprietary one and one based on QEMU.
The QEMU backend is currently under review and will be sent upstream
soon.

Changes since v2 (RFC):

 - Virtqueues: the present queue groups are packed consecutively from
   index 0 (host, device, role), giving 3 virtqueues for a single role
   and 8 for both. The role group is present whenever both
   VIRTIO_USB_F_HOST and VIRTIO_USB_F_DEVICE are negotiated, since the
   driver then needs VIRTIO_USB_CMD_ROLE_GET to learn each port's role.

 - Renamed the remaining "OTG" terminology to "role", and made
   VIRTIO_USB_CMD_ROLE_SET take the target role rather than toggling.

 - Role switch: the device finishes the role change before it sends
   the VIRTIO_USB_CMD_ROLE_SET response, so the driver needs no
   timeout. VIRTIO_USB_EVT_ROLE_CHANGE is a notification sent on any
   role change; the driver reads the new role with
   VIRTIO_USB_CMD_ROLE_GET.

 - Device role: defined the VIRTIO_USB_CMD_DEV_EP_ENABLE payload (the
   9-byte endpoint descriptor, followed by the 6-byte SuperSpeed
   endpoint companion descriptor when applicable).

 - Device role: defined the endpoint ID as the index into the
   GET_ENDPOINT_INFO array, with entry 0 being the control endpoint,
   and encoded it with the direction bit in the endpoint field.
   GET_ENDPOINT_COUNT returns 1..128.

 - Device role: device event buffers are sized for the largest event
   (virtio_usb_dev_bind_event). Added normatives for event port
   ranges, duplicate BIND/UNBIND, and unknown max_speed values.

 - Fixed the semantics of VIRTIO_USB_FLAG_SHORT_NOT_OK, ISO_ASAP and
   ZERO_PACKET per role and transfer type.

 - Host role: defined VIRTIO_USB_VP_MAX_PORTS (8) as the range of the
   leaf device slot (port). A request tag is unique across all
   data queues and identifies the request for VIRTIO_USB_CMD_HOST_CANCEL.
   Bulk streams are not supported: command codes 1 and 2 are reserved,
   stream_id and max_streams are 0.

 - Documented the initialization order (DRIVER_OK before role queries
   and event population) and command completion: the device completes
   every command, and the driver does not reuse buffers of a command it
   stopped waiting for.

 - Converted the constant enums to explicit #define values, matching
   the driver header. Removed VIRTIO_USB_SPEED_WIRELESS (Wireless USB
   is not supported); value 4 is reserved and the other speed values
   are unchanged. Host connect events use LOW, FULL, HIGH, SUPER or
   SUPER_PLUS.

 - Renamed virtio_usb_host_port_event.port_id to port, matching the
   name of the same leaf slot field in host requests. The layout is
   unchanged.

 - Completed the conformance lists, added missing section labels, and
   editorial fixes.

Changes since v1 (RFC):

 - Virtqueue presentation is now per negotiated role, not always-on:
   3 virtqueues (commandq/eventq/dataq) for VIRTIO_USB_F_HOST, 3 for
   VIRTIO_USB_F_DEVICE, and 2 (commandq/eventq) for
   VIRTIO_USB_F_ROLE_SWITCH, instead of always presenting all 8
   regardless of negotiated features.

 - Host role: added a vp_idx field to virtio_usb_request and
   virtio_usb_host_port_event identifying the physical port
   (0..ports-1), redefining the existing port/port_id field to
   identify a leaf device behind that physical port instead (0 for a
   direct device, or a hub downstream port number). This supports a
   physical port that is itself a hub with more than one USB device
   connected behind it, and a device that exposes more than one
   host-role virtual port.

 - Device role: split the CONNECTED event into BIND and UNBIND.
   The new virtio_usb_dev_bind_event carries a max_speed field and an
   optional udc_name_prefix string. A port (device ID) field was also
   added to virtio_usb_dev_event and virtio_usb_dev_setup_event, which
   previously had no way to identify which device role port an event
   applied to.

 - Allowed VIRTIO_USB_SPEED_SUPER_PLUS as a valid max_speed value in
   the Device Bind and Unbind events normative section, where it had
   been inadvertently omitted.

 - Clarified that a device role UDC is virtualized as a whole in this
   version of the specification (single guest per UDC). Sharing a
   single physical UDC across multiple guests - where each guest owns
   a distinct function of a composite gadget hosted on that UDC - is
   a separate approach currently being explored, and is out of scope
   for this specification.

Signed-off-by: Vasilii Ianikeev <vasilii.ianikeev@oss.qualcomm.com>
Co-developed-by: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
Signed-off-by: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
---
 conformance.tex                         |   12 +-
 content.tex                             |    1 +
 device-types/usb/description.tex        | 1740 +++++++++++++++++++++++
 device-types/usb/device-conformance.tex |   31 +
 device-types/usb/driver-conformance.tex |   23 +
 introduction.tex                        |    6 +
 6 files changed, 1809 insertions(+), 4 deletions(-)
 create mode 100644 device-types/usb/description.tex
 create mode 100644 device-types/usb/device-conformance.tex
 create mode 100644 device-types/usb/driver-conformance.tex

diff --git a/conformance.tex b/conformance.tex
index fb16c16..b77c7bf 100644
--- a/conformance.tex
+++ b/conformance.tex
@@ -36,8 +36,9 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
 \ref{sec:Conformance / Driver Conformance / PMEM Driver Conformance},
 \ref{sec:Conformance / Driver Conformance / CAN Driver Conformance},
 \ref{sec:Conformance / Driver Conformance / SPI Controller Driver Conformance},
-\ref{sec:Conformance / Driver Conformance / Media Driver Conformance} or
-\ref{sec:Conformance / Driver Conformance / RTC Driver Conformance}.
+\ref{sec:Conformance / Driver Conformance / Media Driver Conformance},
+\ref{sec:Conformance / Driver Conformance / RTC Driver Conformance} or
+\ref{sec:Conformance / Driver Conformance / USB Driver Conformance}.
 
     \item Clause \ref{sec:Conformance / Legacy Interface: Transitional Device and Transitional Driver Conformance}.
   \end{itemize}
@@ -67,8 +68,9 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
 \ref{sec:Conformance / Device Conformance / PMEM Device Conformance},
 \ref{sec:Conformance / Device Conformance / CAN Device Conformance},
 \ref{sec:Conformance / Device Conformance / SPI Controller Device Conformance},
-\ref{sec:Conformance / Device Conformance / Media Device Conformance} or
-\ref{sec:Conformance / Device Conformance / RTC Device Conformance}.
+\ref{sec:Conformance / Device Conformance / Media Device Conformance},
+\ref{sec:Conformance / Device Conformance / RTC Device Conformance} or
+\ref{sec:Conformance / Device Conformance / USB Device Conformance}.
 
     \item Clause \ref{sec:Conformance / Legacy Interface: Transitional Device and Transitional Driver Conformance}.
   \end{itemize}
@@ -168,6 +170,7 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
 \input{device-types/spi/driver-conformance.tex}
 \input{device-types/media/driver-conformance.tex}
 \input{device-types/rtc/driver-conformance.tex}
+\input{device-types/usb/driver-conformance.tex}
 
 \conformance{\section}{Device Conformance}\label{sec:Conformance / Device Conformance}
 
@@ -262,6 +265,7 @@ \section{Conformance Targets}\label{sec:Conformance / Conformance Targets}
 \input{device-types/spi/device-conformance.tex}
 \input{device-types/media/device-conformance.tex}
 \input{device-types/rtc/device-conformance.tex}
+\input{device-types/usb/device-conformance.tex}
 
 \conformance{\section}{Legacy Interface: Transitional Device and Transitional Driver Conformance}\label{sec:Conformance / Legacy Interface: Transitional Device and Transitional Driver Conformance}
 A conformant implementation MUST be either transitional or
diff --git a/content.tex b/content.tex
index 5de811f..b9b7c2f 100644
--- a/content.tex
+++ b/content.tex
@@ -835,6 +835,7 @@ \chapter{Device Types}\label{sec:Device Types}
 \input{device-types/spi/description.tex}
 \input{device-types/media/description.tex}
 \input{device-types/rtc/description.tex}
+\input{device-types/usb/description.tex}
 
 \chapter{Reserved Feature Bits}\label{sec:Reserved Feature Bits}
 
diff --git a/device-types/usb/description.tex b/device-types/usb/description.tex
new file mode 100644
index 0000000..3064b84
--- /dev/null
+++ b/device-types/usb/description.tex
@@ -0,0 +1,1740 @@
+\section{USB Device}\label{sec:Device Types / USB Device}
+
+A virtio USB device is a dual role device capable of functioning as a
+USB host controller, or a USB device controller, or supporting both
+roles. Additionally, the device supports switching between the USB
+host role and USB device role.
+
+A USB device supports one or more ports. Each port can operate as a
+USB host controller port, USB device controller port, or a dual-role
+port that allows role switching, depending on the device's capabilities.
+
+This section relies on definitions from USB specification 2.0
+(\hyperref[intro:USB2]{USB2}) and USB specification 3.2
+(\hyperref[intro:USB3.2]{USB3.2}).
+
+\subsection{Device ID}\label{sec:Device Types / USB Device / Device ID}
+
+49
+
+\subsection{Virtqueues}\label{sec:Device Types / USB Device / Virtqueues}
+
+The device has up to three groups of virtqueues. Which groups exist
+depends on the negotiated features:
+
+\begin{description}
+\item[Host group] commandq(host), eventq(host), dataq(host). Present
+  if and only if VIRTIO_USB_F_HOST is negotiated.
+\item[Device group] commandq(device), eventq(device), dataq(device).
+  Present if and only if VIRTIO_USB_F_DEVICE is negotiated.
+\item[Role group] commandq(role), eventq(role). Present if and only if
+  both VIRTIO_USB_F_HOST and VIRTIO_USB_F_DEVICE are negotiated,
+  regardless of whether VIRTIO_USB_F_SWITCH_ROLE is negotiated.
+\end{description}
+
+The groups that are present are numbered consecutively from 0, in the
+order host group, device group, role group, and the queues inside a
+group keep the order listed above. A group that is not present takes
+no virtqueue index. This gives the following layouts:
+
+\begin{tabular}{|l|l|l|}
+\hline
+Index & VIRTIO_USB_F_HOST and & Only VIRTIO_USB_F_HOST, or \\
+      & VIRTIO_USB_F_DEVICE  & only VIRTIO_USB_F_DEVICE \\
+\hline
+0 & commandq(host)   & commandq(host) or commandq(device) \\
+1 & eventq(host)     & eventq(host) or eventq(device) \\
+2 & dataq(host)      & dataq(host) or dataq(device) \\
+3 & commandq(device) & --- \\
+4 & eventq(device)   & --- \\
+5 & dataq(device)    & --- \\
+6 & commandq(role)   & --- \\
+7 & eventq(role)     & --- \\
+\hline
+\end{tabular}
+
+A device with a single role therefore has 3 virtqueues, and a device
+with both roles has 8.
+
+The role group is needed whenever both roles are negotiated, because
+the driver then cannot tell the role of a port without asking: it
+sends VIRTIO_USB_CMD_ROLE_GET for each port during initialization (see
+\nameref{sec:Device Types / USB Device / Device Operation: Role switch}).
+
+The command queue in the USB host role is used by the driver to send USB
+command messages to the device. The device replies with responses
+over the same queue.
+
+The event queue in the USB host role is used by the device to send
+notifications about events to the driver.
+
+The data queue in the USB host role is used to submit URBs (USB Request
+blocks) to the device. The device replies with a response over the
+same data queue.
+
+The command queue in the USB device role is used by the driver to
+send USB device controller commands to the device. The device replies
+with a response over the same queue.
+
+The event queue in the USB device role is used by the device to
+deliver USB events such as bind, unbind, suspend, and resume to the
+driver.
+
+The data queue in the USB device role is used by the driver to post
+transfer buffers for all USB Endpoints --- transmit buffers for IN
+endpoints, and receive buffers for OUT endpoints.
+
+The role command queue is used by the driver to get or set the
+current USB role (host or device) of a port. The device replies over
+the same queue.
+
+The role event queue is used by the device to notify the driver that
+the role of a port has changed.
+
+Each command occupies one request buffer and one response buffer on a
+command queue. The driver waits for the device to use the buffers
+before it acts on the response. A driver can stop waiting for a
+command after a timeout, for example 1 second, and treat the command as
+failed. The device can still use the buffers of such a command later.
+
+\devicenormative{\subsubsection}{Virtqueues}{Device Types / USB Device / Virtqueues}
+
+\begin{itemize}
+  \item The device MUST present the host group if and only if
+    VIRTIO_USB_F_HOST is negotiated.
+  \item The device MUST present the device group if and only if
+    VIRTIO_USB_F_DEVICE is negotiated.
+  \item The device MUST present the role group if and only if both
+    VIRTIO_USB_F_HOST and VIRTIO_USB_F_DEVICE are negotiated.
+  \item The device MUST number the virtqueues as described in
+    \ref{sec:Device Types / USB Device / Virtqueues}.
+  \item The device MUST eventually complete every command on a command
+    queue.
+  \item The device SHOULD complete each command within 1 second.
+\end{itemize}
+
+\drivernormative{\subsubsection}{Virtqueues}{Device Types / USB Device / Virtqueues}
+
+\begin{itemize}
+  \item The driver MUST NOT use the host group if VIRTIO_USB_F_HOST is
+    not negotiated (see
+    \nameref{sec:Device Types / USB Device / Feature bits}).
+  \item The driver MUST NOT use the device group if VIRTIO_USB_F_DEVICE
+    is not negotiated.
+  \item The driver MUST NOT use the role group unless both
+    VIRTIO_USB_F_HOST and VIRTIO_USB_F_DEVICE are negotiated.
+  \item The driver MUST derive virtqueue indices from the negotiated
+    features as described in
+    \ref{sec:Device Types / USB Device / Virtqueues}.
+  \item The driver MUST NOT reuse or free the buffers of a command
+    before the device has used them, including after the driver has
+    stopped waiting for the command.
+\end{itemize}
+
+\subsection{Feature bits}\label{sec:Device Types / USB Device / Feature bits}
+
+\begin{description}
+\item[VIRTIO_USB_F_HOST (0)] Indicates whether the device is
+capable of operating in the USB host role.
+\item[VIRTIO_USB_F_DEVICE (1)] Indicates whether the device is
+capable of operating in the USB device role.
+\item[VIRTIO_USB_F_SWITCH_ROLE (2)] Indicates whether the device
+has ports that support dynamic switching between the USB host and
+device roles. Requires VIRTIO_USB_F_HOST and VIRTIO_USB_F_DEVICE.
+\end{description}
+
+\devicenormative{\subsubsection}{Feature bit requirements}{Device Types / USB Device / Feature bits / Feature bit requirements}
+
+\begin{itemize}
+  \item The device MUST offer at least one of VIRTIO_USB_F_HOST and
+    VIRTIO_USB_F_DEVICE.
+  \item The device MUST NOT offer VIRTIO_USB_F_SWITCH_ROLE unless both
+    VIRTIO_USB_F_HOST and VIRTIO_USB_F_DEVICE are also offered.
+\end{itemize}
+
+\drivernormative{\subsubsection}{Feature bit requirements}{Device Types / USB Device / Feature bits / Feature bit requirements}
+
+\begin{itemize}
+  \item The driver MUST accept at least one of VIRTIO_USB_F_HOST and
+    VIRTIO_USB_F_DEVICE.
+  \item The driver MUST NOT accept VIRTIO_USB_F_SWITCH_ROLE unless it
+    also accepts both VIRTIO_USB_F_HOST and VIRTIO_USB_F_DEVICE.
+\end{itemize}
+
+
+\subsection{Device configuration layout}\label{sec:Device Types / USB Device / Device configuration layout}
+
+\begin{lstlisting}
+struct virtio_usb_config {
+	le32 ports;
+};
+\end{lstlisting}
+
+A configuration space contains the following fields:
+
+\begin{description}
+\item[\field{ports}] (driver-read-only) Indicates the total number of
+USB ports supported by the device.
+\end{description}
+
+The \field{port} field used throughout the protocol is a zero-based
+index in the range 0 to \field{ports} - 1, identifying a physical USB
+controller port. The virtio device manages the mapping from port index
+to physical USB connection internally; USB device addresses assigned
+during enumeration are not visible in the virtio protocol.
+
+For the USB host role specifically, a physical USB controller port may
+itself be a hub with one or more USB devices connected behind it. The
+\field{vp_idx} field (see
+\nameref{sec:Device Types / USB Device / Device Operation: Host role / Host Notifications}
+and \nameref{sec:Device Types / USB Device / Device Operation: Data queues})
+identifies the physical port in the range 0 to \field{ports} - 1, while
+the \field{port} field in those same structures
+identifies a specific leaf device behind that physical port (a direct
+device, or a downstream port of a hub connected to it), rather than the
+physical port itself. Leaf devices are numbered with slots 0 to
+VIRTIO_USB_VP_MAX_PORTS - 1 within each physical port:
+
+\begin{lstlisting}
+#define VIRTIO_USB_VP_MAX_PORTS 8
+\end{lstlisting}
+
+\devicenormative{\subsubsection}{Device configuration layout}{Device Types / USB Device / Device configuration layout}
+
+\begin{itemize}
+\item The device MUST set \field{ports} to a non-zero value.
+\item The device MUST NOT set \field{ports} to a value greater than
+  65535, as the port field in device-role command structures
+  (virtio_usb_dev_cmd_hdr) and data queue request structures
+  (virtio_usb_request) is 16 bits wide.
+\end{itemize}
+
+\drivernormative{\subsubsection}{Device configuration layout}{Device Types / USB Device / Device configuration layout}
+
+\begin{itemize}
+\item The driver MUST NOT write to the \field{ports} field.
+\end{itemize}
+
+\subsection{Device Initialization}\label{sec:Device Types / USB Device / Device Initialization}
+
+\begin{enumerate}
+\item The driver configures all queues.
+\item The driver reads the \field{ports} field.
+\item The driver sets the DRIVER_OK status bit.
+\item If both VIRTIO_USB_F_HOST and VIRTIO_USB_F_DEVICE have been
+negotiated, the driver sends VIRTIO_USB_CMD_ROLE_GET to retrieve the
+current role of each port. Otherwise every port has the single
+negotiated role.
+\item The driver populates event queues with empty buffers based on
+negotiated features:
+
+\begin{itemize}
+\item The driver populates the USB host role event queue if
+VIRTIO_USB_F_HOST has been negotiated.
+\item The driver populates the USB device role event queue if
+VIRTIO_USB_F_DEVICE has been negotiated.
+\item The driver populates the role event queue if both
+VIRTIO_USB_F_HOST and VIRTIO_USB_F_DEVICE have been negotiated.
+\end{itemize}
+
+\item The driver waits for events: VIRTIO_USB_EVT_HOST_PORT_CONNECTED
+for ports in the USB host role, and VIRTIO_USB_EVT_DEV_BIND for ports
+in the USB device role.
+
+\end{enumerate}
+
+\drivernormative{\subsubsection}{Device Initialization}{Device Types / USB Device / Device Initialization}
+
+\begin{enumerate}
+\item The driver MUST populate the USB host role event queue with empty
+buffers of at least the size of struct virtio_usb_host_port_event if
+VIRTIO_USB_F_HOST has been negotiated.
+\item The driver MUST populate the USB device role event queue with
+empty buffers of at least the size of struct virtio_usb_dev_bind_event
+(71 bytes), the largest device role event, if VIRTIO_USB_F_DEVICE has
+been negotiated.
+\item The driver MUST populate the role event queue with empty
+buffers of at least the size of struct virtio_usb_role_event if both
+VIRTIO_USB_F_HOST and VIRTIO_USB_F_DEVICE have been negotiated.
+\item If both VIRTIO_USB_F_HOST and VIRTIO_USB_F_DEVICE have been
+negotiated, the driver MUST send VIRTIO_USB_CMD_ROLE_GET for each port
+before using any role-dependent functionality of that port.
+\end{enumerate}
+
+\devicenormative{\subsubsection}{Device Initialization}{Device Types / USB Device / Device Initialization}
+
+\begin{itemize}
+\item The device MUST present a valid, non-zero \field{ports} value
+  in the configuration space before the driver completes initialization.
+\end{itemize}
+
+\subsection{Device Operation: Data queues}\label{sec:Device Types / USB Device / Device Operation: Data queues}
+
+Data queues are used to exchange USB data between driver and the device.
+For the USB host and the USB device roles, all data messages are placed
+into their respective role-specific data queues.
+
+They use the following common definitions:
+
+\begin{lstlisting}
+/* USB data transfer direction */
+#define VIRTIO_USB_DIR_OUT 0
+#define VIRTIO_USB_DIR_IN  1
+
+/* USB endpoint direction mask */
+#define VIRTIO_USB_EP_DIR_OUT 0
+#define VIRTIO_USB_EP_DIR_IN  0x80
+
+/* USB endpoint transfer types; also used as bit positions
+ * in the virtio_usb_dev_ep_info.types capability bitmap */
+#define VIRTIO_USB_EP_CONTROL     0
+#define VIRTIO_USB_EP_INTERRUPT   1
+#define VIRTIO_USB_EP_BULK        2
+#define VIRTIO_USB_EP_ISOCHRONOUS 3
+
+/* USB endpoint data transfer flags */
+#define VIRTIO_USB_FLAG_SHORT_NOT_OK (1 << 0)
+#define VIRTIO_USB_FLAG_ISO_ASAP     (1 << 1)
+#define VIRTIO_USB_FLAG_ZERO_PACKET  (1 << 2)
+
+/* common status codes */
+#define VIRTIO_USB_S_OK            0
+#define VIRTIO_USB_S_ERR_BAD_MSG   1
+#define VIRTIO_USB_S_ERR_INTERNAL  2
+#define VIRTIO_USB_S_ERR_NO_DEVICE 3
+#define VIRTIO_USB_S_ERR_ISO_XFER  4
+#define VIRTIO_USB_S_ERR_ISO_BIG   5
+#define VIRTIO_USB_S_ERR_DATA_IN   6
+#define VIRTIO_USB_S_ERR_DATA_OUT  7
+#define VIRTIO_USB_S_ERR_MSG_SIZE  8
+#define VIRTIO_USB_S_ERR_OVERFLOW  9
+#define VIRTIO_USB_S_ERR_STALL     10
+#define VIRTIO_USB_S_ERR_SHORT_PKT 11
+#define VIRTIO_USB_S_ERR_CANCELLED 12
+\end{lstlisting}
+
+A data message consists of a request part, a response part and
+optionally a data buffer which can be either device readable or device
+writable, based on the direction of USB data transfer.
+
+A request part has, or consists of, a header which uses the following
+layout structure:
+
+\begin{lstlisting}
+struct virtio_usb_request {
+	le64 tag;
+	le16 vp_idx; /* USB host role only, reserved otherwise */
+	le16 port; /* host: leaf slot, device: port index */
+	le16 endpoint; /* Endpoint ID */
+	le16 transfer_type; /* VIRTIO_USB_EP_XXX */
+	le16 transfer_flags; /* VIRTIO_USB_FLAG_XXX */
+	le16 padding;
+	union {
+		/* transfer_type = VIRTIO_USB_EP_CONTROL */
+		struct {
+			u8 setup[8];
+		} control;
+		/* transfer_type = VIRTIO_USB_EP_INTERRUPT */
+		struct {
+			le32 interval;
+		} interrupt;
+		/* transfer_type = VIRTIO_USB_EP_BULK */
+		struct {
+			le32 stream_id;
+		} bulk;
+		/* transfer_type = VIRTIO_USB_EP_ISOCHRONOUS */
+		struct {
+			le32 interval;
+			le32 start_frame;
+			le32 number_of_packets;
+			le32 padding;
+		} iso;
+	};
+};
+\end{lstlisting}
+
+The request header contains the following device-readable fields:
+
+\begin{description}
+\item[\field{tag}] Specifies an identifier for the data request, which
+can be used to cancel it later. Tags are unique across all data
+queues of the device, so that a cancel command never matches a request
+other than the one it was sent for, even if the request it was sent
+for has already completed.
+\item[\field{vp_idx}] On the USB host role data queue, specifies the
+physical USB controller port (see
+\nameref{sec:Device Types / USB Device / Device configuration layout}).
+Reserved on the USB device role data queue: the driver sets it to 0
+and the device ignores it.
+\item[\field{port}] On the USB host role data queue, specifies the leaf
+device within \field{vp_idx} that the data is destined for (see
+\nameref{sec:Device Types / USB Device / Device Operation: Host role / Host Notifications}).
+On the USB device role data queue, specifies the port index (see
+\nameref{sec:Device Types / USB Device / Device configuration layout}).
+\item[\field{endpoint}] Specifies the target endpoint. Bit 7 specifies
+the direction (VIRTIO_USB_EP_DIR_IN = 0x80, VIRTIO_USB_EP_DIR_OUT =
+0x00). Bits 15:8 are reserved and MUST be set to 0. The meaning of the
+remaining bits depends on the role:
+
+\begin{itemize}
+\item On the USB host role data queue, \field{endpoint} uses the same
+encoding as USB \field{bEndpointAddress} (USB 2.0
+(\hyperref[intro:USB2]{USB2}) Table 9-13): bits 3:0 specify the
+endpoint number (0--15) and bits 6:4 are reserved and MUST be set to 0.
+\item On the USB device role data queue, bits 6:0 specify the endpoint
+ID (see
+\nameref{sec:Device Types / USB Device / Device Operation: Device role / Device Commands}).
+\end{itemize}
+\item[\field{transfer_type}] Specifies the type of data transfer:
+
+\begin{itemize}
+\item VIRTIO_USB_EP_CONTROL - USB control transfer described in USB 2.0
+specification (\hyperref[intro:USB2]{USB2}) Section 4.7.1 and Chapter 4.
+\item VIRTIO_USB_EP_INTERRUPT - USB interrupt transfer described in USB
+2.0 specification (\hyperref[intro:USB2]{USB2}) Section 4.7.3 and
+Chapter 4.
+\item VIRTIO_USB_EP_BULK -  USB bulk transfer described in USB 2.0
+specification (\hyperref[intro:USB2]{USB2}) Section 4.7.2 and Chapter 4.
+\item VIRTIO_USB_EP_ISOCHRONOUS - USB isochronous transfer described in
+USB 2.0 specification (\hyperref[intro:USB2]{USB2}) Section 4.7.4 and
+Chapter 4.
+\end{itemize}
+
+\item[\field{transfer_flags}] Specifies the flags which could affect the USB data
+transfer, which could be combination of below:
+
+\begin{itemize}
+\item VIRTIO_USB_FLAG_SHORT_NOT_OK - Applies to transfers in which the
+driver receives data (VIRTIO_USB_DIR_IN in the USB host role, an OUT
+endpoint in the USB device role). A transfer that ends with less data
+than the data buffer length is completed with
+VIRTIO_USB_S_ERR_SHORT_PKT instead of VIRTIO_USB_S_OK.
+\item VIRTIO_USB_FLAG_ISO_ASAP - USB host role only. Specific to
+VIRTIO_USB_EP_ISOCHRONOUS transfer type and specifies to use the first
+expired slot in ISO scheduling.
+\item VIRTIO_USB_FLAG_ZERO_PACKET - Applies to bulk and interrupt
+transfers in which the driver sends data (VIRTIO_USB_DIR_OUT in the
+USB host role, an IN endpoint in the USB device role), and to the IN
+data stage of VIRTIO_USB_EP_CONTROL transfers in the USB device role.
+If the data buffer length is a non-zero multiple of the endpoint's
+maximum packet size, the transfer is terminated with an additional
+zero-length packet.
+\end{itemize}
+
+The device ignores a flag that does not apply to the transfer type
+and direction of the request.
+
+\item[\field{setup}] Specifies setup packet used for
+VIRTIO_USB_EP_CONTROL transfer_type for the USB host role, in the
+raw USB wire format defined by USB 2.0
+(\hyperref[intro:USB2]{USB2}) Table 9-2. The wValue, wIndex, and
+wLength sub-fields are in little-endian byte order.
+\item[\field{interval}] Specifies polling interval used for ISO and
+interrupt endpoints for the USB host role.
+\item[\field{stream_id}] Reserved for bulk stream transfers. Bulk
+streams are not supported in this version of the specification, and
+this field MUST be set to 0.
+\item[\field{start_frame}] Specifies start frame for
+VIRTIO_USB_EP_ISOCHRONOUS transfer_type for USB host role, using the
+same frame number coordinate space as \field{frame_number} returned
+by VIRTIO_USB_CMD_DEV_GET_FRAME_NUMBER.
+\item[\field{number_of_packets}] Specifies number of ISO packets in the
+data request for VIRTIO_USB_EP_ISOCHRONOUS transfer_type for the USB
+host role.
+\item[\field{padding}] Reserved. Must be set to 0.
+\end{description}
+
+In the case of isochronous data transfers for the USB host role, the
+request header is immediately followed by an array of
+virtio_usb_iso_packet structures in the same buffer, where the number
+of elements matches the value specified in the
+\field{number_of_packets} field.
+
+virtio_usb_iso_packet has the following layout structure:
+
+\begin{lstlisting}
+struct virtio_usb_iso_packet {
+	le32 offset;
+	le32 length;
+};
+\end{lstlisting}
+
+The virtio_usb_iso_packet packet contains the following device-readable
+fields:
+
+\begin{description}
+\item[\field{offset}] Specifies offset within specified data buffer for
+the packet.
+\item[\field{length}] For VIRTIO_USB_DIR_OUT transfers, specifies the
+number of bytes to send for this packet from the data buffer at the
+given \field{offset}. For VIRTIO_USB_DIR_IN transfers, specifies the
+maximum number of bytes that may be received into the buffer at the
+given \field{offset}. The \field{actual_length} field in the
+corresponding virtio_usb_iso_status entry indicates the actual bytes
+transferred.
+\end{description}
+
+The request part may be followed by an additional device-readable data
+buffer for data transfer to a port in USB host role with data direction
+VIRTIO_USB_DIR_OUT, or a port in USB device role with data direction
+VIRTIO_USB_DIR_IN. For isochronous transfers, this data buffer is a
+separate buffer placed after the iso_packet array.
+
+For VIRTIO_USB_EP_CONTROL transfers with VIRTIO_USB_DIR_IN, the data
+buffer length MUST be at least the wLength value specified in the
+\field{setup} packet. A device response shorter than wLength is a
+short transfer and is governed by the VIRTIO_USB_FLAG_SHORT_NOT_OK
+flag in the usual way.
+
+A response part has, or consists of, a common header containing the
+following layout structure:
+
+\begin{lstlisting}
+struct virtio_usb_response {
+	le32 status; /* VIRTIO_USB_S_XXX */
+	le32 actual_length;
+	le32 interval; /* type = VIRTIO_USB_EP_INTERRUPT/ISOCHRONOUS */
+	le32 start_frame; /* type = VIRTIO_USB_EP_ISOCHRONOUS */
+};
+\end{lstlisting}
+
+The response contains the following device-writable fields:
+\begin{description}
+\item[\field{status}] Indicates status of transfer updated by the
+device.
+\item[\field{actual_length}] Indicates actual bytes of data transferred or
+received.
+\item[\field{interval}] Indicates the actual polling interval when
+VIRTIO_USB_FLAG_ISO_ASAP \field{transfer_flags} is specified and
+\field{transfer_type} is VIRTIO_USB_EP_ISOCHRONOUS in the data
+request by the driver for USB host role. For
+VIRTIO_USB_EP_INTERRUPT transfers, indicates the actual polling
+interval used by the host controller.
+\item[\field{start_frame}] Indicates the actual start frame when
+VIRTIO_USB_FLAG_ISO_ASAP \field{transfer_flags} is specified and
+\field{transfer_type} is VIRTIO_USB_EP_ISOCHRONOUS in the data
+request by the driver for USB host role. Uses the same frame number
+coordinate space as \field{frame_number}.
+\end{description}
+
+In the case of isochronous data transfers for the USB host role, the
+response header is immediately followed by an array of
+virtio_usb_iso_status structures in the same buffer, where the number
+of elements matches the value specified in the
+\field{number_of_packets} field in the request header.
+
+virtio_usb_iso_status has the following layout structure:
+
+\begin{lstlisting}
+struct virtio_usb_iso_status {
+	le32 status; /* VIRTIO_USB_S_XXX */
+	le32 actual_length;
+};
+\end{lstlisting}
+
+The virtio_usb_iso_status contains the following device-writable fields:
+
+\begin{description}
+\item[\field{status}] Indicates status of the iso packet transfer
+(VIRTIO_USB_S_XXX).
+\item[\field{actual_length}] Indicates actual length of data transmitted
+or received for a specific iso packet.
+\end{description}
+
+The response part may be followed by an additional device-writable data
+buffer for VIRTIO_USB_DIR_IN data transfer for a port in USB host role,
+or VIRTIO_USB_DIR_OUT transfer for a port in USB device role. For
+isochronous transfers, this data buffer is a separate buffer placed
+after the iso_status array.
+
+Note: for the USB device role, IN and OUT directions follow the USB
+convention of naming endpoints relative to the USB host. A device-role
+IN endpoint transmits data from the gadget to the USB host; the driver
+provides the transmit data as a device-readable buffer. A device-role
+OUT endpoint receives data from the USB host into the gadget; the
+device writes the received data into a device-writable buffer. This is
+the inverse of the host-role convention, where VIRTIO_USB_DIR_OUT means
+the driver is sending and VIRTIO_USB_DIR_IN means the driver is
+receiving.
+
+\paragraph{Status Codes}
+
+The following status codes are used by the device to indicate the
+outcome of an operation. These codes may appear in response structures
+such as virtio_usb_response and virtio_usb_iso_status,
+and are applicable to both data transfers and command executions
+throughout the Virtio USB specification.
+
+\begin{itemize}
+\item VIRTIO_USB_S_OK - The operation completed successfully.
+
+\item VIRTIO_USB_S_ERR_BAD_MSG - The request contained invalid or
+unsupported values. This can include:
+
+\begin{itemize}
+\item Unsupported transfer type.
+\item Invalid or unsupported periodic transfer interval.
+\item Attempt to change interval for isochronous transfers.
+\end{itemize}
+
+\item VIRTIO_USB_S_ERR_INTERNAL - An unspecified internal error occurred
+within the device. This includes USB bus-level errors such as CRC
+errors, bit-stuffing errors, and no-response timeouts.
+\item VIRTIO_USB_S_ERR_NO_DEVICE - The USB device was removed or is no
+longer available.
+\item VIRTIO_USB_S_ERR_ISO_XFER - This error is specific to USB host
+role data transfers. It indicates that the VIRTIO_USB_FLAG_ISO_ASAP
+flag was not set in the request, and the specified \field{start_frame}
+has already expired for all frames in which the isochronous packets were
+to be scheduled.
+\item VIRTIO_USB_S_ERR_ISO_BIG - This error is specific to USB host role
+data transfers. It indicates that the host controller was unable to
+schedule the requested number of isochronous packets.
+\item VIRTIO_USB_S_ERR_DATA_IN - This error is specific to USB host role
+data transfers. During a data transfer with direction VIRTIO_USB_DIR_IN,
+the USB host controller received data from an endpoint faster than it
+could be written to system.
+\item VIRTIO_USB_S_ERR_DATA_OUT - This error is specific to USB host
+role data transfers. During a data transfer with direction
+VIRTIO_USB_DIR_OUT, the USB host controller could not retrieve data from
+system memory fast enough to maintain the required USB data rate.
+\item VIRTIO_USB_S_ERR_MSG_SIZE - The message size was invalid. This can
+occur in the following cases:
+
+\begin{itemize}
+\item The endpoint's maximum packet size is zero or not usable in the
+current interface alternate setting.
+\item An isochronous packet exceeds the endpoint's maximum packet size.
+\item The requested data transfer length is too large.
+\end{itemize}
+
+\item VIRTIO_USB_S_ERR_OVERFLOW - The amount of data returned by the
+endpoint exceeded either the endpoint's maximum packet size or the
+remaining buffer size.
+\item VIRTIO_USB_S_ERR_STALL - The remote USB endpoint returned a STALL
+handshake PID, indicating a protocol stall condition.
+
+\item VIRTIO_USB_S_ERR_SHORT_PKT - The data read from the endpoint did
+not fill the specified buffer, and the VIRTIO_USB_FLAG_SHORT_NOT_OK
+flag was set in the transfer flags.
+\item VIRTIO_USB_S_ERR_CANCELLED - The request was cancelled before
+completion.
+\end{itemize}
+
+\drivernormative{\subsubsection}{Device Operation: Data queues}{Device Types / USB Device / Device Operation: Data queues}
+
+\begin{enumerate}
+\item The driver MUST set \field{tag} to a value that it has not used
+for any other data request on any data queue of the device. A driver
+can satisfy this with a 64-bit counter.
+\item The driver MUST set \field{stream_id} to 0.
+\item The driver MUST initialize the \field{padding} bytes to 0.
+\item The driver MUST NOT set undefined \field{transfer_flags} and
+\field{transfer_types}.
+\end{enumerate}
+
+\devicenormative{\subsubsection}{Device Operation: Data queues}{Device Types / USB Device / Device Operation: Data queues}
+
+\begin{enumerate}
+\item The device MAY complete data messages out of order.
+\item The device MUST eventually complete all data requests that have
+  not been cancelled.
+\item If the \field{status} field in the virtio_usb_response is
+VIRTIO_USB_S_OK, the device MUST set \field{actual_length} of
+virtio_usb_response to actual bytes of data transferred or
+received.
+\item If the \field{status} field in the virtio_usb_iso_status is
+VIRTIO_USB_S_OK for isochronous data responses for the host role,
+the device MUST set \field{actual_length} of
+virtio_usb_iso_status to actual bytes of data transferred or
+received.
+\item If VIRTIO_USB_FLAG_SHORT_NOT_OK is set and applies to the
+request, and the transfer ends with less data than the data buffer
+length, the device MUST complete the request with
+VIRTIO_USB_S_ERR_SHORT_PKT and set \field{actual_length} to the number
+of bytes received.
+\item If VIRTIO_USB_FLAG_ZERO_PACKET is set and applies to the request,
+and the data buffer length is a non-zero multiple of the endpoint's
+maximum packet size, the device MUST terminate the transfer with a
+zero-length packet.
+\end{enumerate}
+
+\subsection{Device Operation: Host role}\label{sec:Device Types / USB Device / Device Operation: Host role}
+
+All command messages for the USB host are placed into the host command
+queue by the driver, and all notifications are placed into the host
+event queue by the device.
+
+The virtio device executes USB transactions on the physical hardware
+transparently. After receiving VIRTIO_USB_EVT_HOST_PORT_CONNECTED, the
+driver enables the port and submits USB transfers via the host data
+queue. Enumeration transfers (SET_ADDRESS, GET_DESCRIPTOR,
+SET_CONFIGURATION) are submitted as VIRTIO_USB_EP_CONTROL requests on
+the host data queue alongside all other control, bulk, interrupt, and
+isochronous transfers. Port management operations such as port power
+and port reset are managed locally by the driver and do not require
+virtio commands.
+
+The following definitions specify the host command types, host event
+types, and USB speed values:
+
+\begin{lstlisting}
+/* host command request types */
+#define VIRTIO_USB_CMD_HOST_CANCEL 0
+/* 1 and 2 are reserved */
+
+/* host event types */
+#define VIRTIO_USB_EVT_HOST_PORT_CONNECTED    0
+#define VIRTIO_USB_EVT_HOST_PORT_DISCONNECTED 1
+
+/* USB speed values; 4 is reserved */
+#define VIRTIO_USB_SPEED_UNKNOWN    0 /* unknown speed */
+#define VIRTIO_USB_SPEED_LOW        1 /* usb low speed */
+#define VIRTIO_USB_SPEED_FULL       2 /* usb full speed */
+#define VIRTIO_USB_SPEED_HIGH       3 /* usb high speed */
+#define VIRTIO_USB_SPEED_SUPER      5 /* usb super speed */
+#define VIRTIO_USB_SPEED_SUPER_PLUS 6 /* usb super speed plus */
+\end{lstlisting}
+
+\paragraph{Host notifications}\label{sec:Device Types / USB Device / Device Operation: Host role / Host Notifications}
+
+Host notifications consist of a virtio_usb_host_port_event structure,
+which uses the following layout structure:
+
+\begin{lstlisting}
+struct virtio_usb_host_port_event {
+	le32 code; /* VIRTIO_USB_EVT_HOST_PORT_XXX */
+	le32 vp_idx;
+	le32 port;
+	le32 speed; /* VIRTIO_USB_SPEED_XXX */
+};
+\end{lstlisting}
+
+The virtio_usb_host_port_event structure has the following
+device-writable fields:
+
+\begin{description}
+\item[\field{code}] Indicates a host event type:
+\begin{itemize}
+\item VIRTIO_USB_EVT_HOST_PORT_CONNECTED - A USB device has been
+connected to the host controller port.
+\item VIRTIO_USB_EVT_HOST_PORT_DISCONNECTED - A USB device has been
+disconnected from the host controller port.
+\end{itemize}
+\item[\field{vp_idx}] Indicates the physical USB controller port,
+ranging from 0 to \field{ports} - 1 (see
+\nameref{sec:Device Types / USB Device / Device configuration layout}).
+\item[\field{port}] Indicates the leaf device slot within that
+physical port that the event applies to, in the range 0 to
+VIRTIO_USB_VP_MAX_PORTS - 1: 0 for a direct device connected to the
+physical port, or the downstream port number of a hub connected to the
+physical port, for a device connected behind that hub.
+\item[\field{speed}] Indicates speed of the connected USB device to the
+host controller port (VIRTIO_USB_SPEED_XXX).
+\end{description}
+
+\devicenormative{\subparagraph}{Host Notifications}{Device Types / USB Device / Device Operation: Host role / Host Notifications}
+
+\begin{itemize}
+\item The device MUST NOT set undefined event code values.
+\item The device MUST set the \field{speed} field to
+  VIRTIO_USB_SPEED_UNKNOWN for
+  VIRTIO_USB_EVT_HOST_PORT_DISCONNECTED events.
+\item For VIRTIO_USB_EVT_HOST_PORT_CONNECTED events, the device MUST
+  set the \field{speed} field to VIRTIO_USB_SPEED_LOW,
+  VIRTIO_USB_SPEED_FULL, VIRTIO_USB_SPEED_HIGH, VIRTIO_USB_SPEED_SUPER
+  or VIRTIO_USB_SPEED_SUPER_PLUS.
+\item The device MUST set \field{vp_idx} to a value less than
+  \field{ports} and \field{port} to a value less than
+  VIRTIO_USB_VP_MAX_PORTS.
+\end{itemize}
+
+\drivernormative{\subparagraph}{Host Notifications}{Device Types / USB Device / Device Operation: Host role / Host Notifications}
+
+\begin{itemize}
+\item The driver MUST ignore an event whose \field{vp_idx} is not less
+  than \field{ports} or whose \field{port} is not less than
+  VIRTIO_USB_VP_MAX_PORTS.
+\item The driver SHOULD treat a VIRTIO_USB_EVT_HOST_PORT_CONNECTED
+  event with any other \field{speed} value as not connecting a device.
+\end{itemize}
+
+\paragraph{Host commands}\label{sec:Device Types / USB Device / Device Operation: Host role / Host commands}
+
+Host commands consist of a request part and a response part.
+
+A request part has, or consists of, a common header which uses the
+following layout structure:
+
+\begin{lstlisting}
+struct virtio_usb_host_cmd_hdr {
+	le32 code; /* VIRTIO_USB_CMD_HOST_XXX */
+	le32 port; /* Leaf device slot */
+};
+\end{lstlisting}
+
+The request header contains the following device-readable fields:
+
+\begin{description}
+\item[\field{code}] Specifies a host role command request type
+(VIRTIO_USB_CMD_HOST_XXX). Command codes 1 and 2 are reserved for bulk
+stream management, which is not supported in this version of the
+specification.
+\item[\field{port}] Specifies the leaf device slot (\field{port} of
+virtio_usb_host_port_event) that the command applies to.
+\end{description}
+
+A response part has, or consists of, a common header which uses the
+following layout structure:
+
+\begin{lstlisting}
+struct virtio_usb_cmd_status {
+	le32 code; /* VIRTIO_USB_S_XXX */
+};
+\end{lstlisting}
+
+The response header contains the following device-writable fields:
+
+\begin{description}
+\item[\field{code}] Indicates the command status (VIRTIO_USB_S_XXX).
+\end{description}
+
+\devicenormative{\subparagraph}{Host commands}{Device Types / USB Device / Device Operation: Host role / Host commands}
+
+The device MUST complete a host command with an undefined or reserved
+\field{code} with VIRTIO_USB_S_ERR_BAD_MSG.
+
+\paragraph{Host Cancel command}
+
+A special command is used to cancel a previously submitted data
+request on the host data queue.
+
+The request part uses the following structure definition:
+
+\begin{lstlisting}
+struct virtio_usb_host_cmd_cancel {
+	struct virtio_usb_host_cmd_hdr hdr; /* .code = VIRTIO_USB_CMD_HOST_CANCEL */
+	le64 tag;
+};
+\end{lstlisting}
+
+The request contains the following device-readable fields:
+
+\begin{description}
+\item[\field{hdr}] Specifies command header with command code and the
+leaf device slot of the request to be cancelled.
+\item[\field{tag}] Specifies the \field{tag} of the data request to be
+cancelled. Since tags are unique across the device, \field{tag} alone
+identifies the request.
+\end{description}
+
+The response consists of the virtio_usb_cmd_status structure indicating the
+result of the cancellation attempt.
+
+\devicenormative{\subparagraph}{Host Cancel command}{Device Types / USB Device / Device Operation: Host role / Host Cancel command}
+
+If the data request for the specified \field{tag} is not completed
+in the device, it MUST complete it with a virtio_usb_response
+with \field{status} VIRTIO_USB_S_ERR_CANCELLED before or after
+completing the cancel command.
+If the data request for the specified \field{tag} is not found or has
+already completed, the device MUST set the cancel response
+\field{status} to VIRTIO_USB_S_OK.
+
+\drivernormative{\subsubsection}{Device Operation: Host role}{Device Types / USB Device / Device Operation: Host role}
+
+\begin{itemize}
+\item The driver MUST NOT submit data requests on the host data queue
+  for a port that has not received
+  VIRTIO_USB_EVT_HOST_PORT_CONNECTED, or that has received
+  VIRTIO_USB_EVT_HOST_PORT_DISCONNECTED.
+\item The driver MUST set \field{vp_idx} of a host data request to a
+  value less than \field{ports} and \field{port} to a value less than
+  VIRTIO_USB_VP_MAX_PORTS.
+\item For \field{transfer_type} VIRTIO_USB_EP_CONTROL, the driver MUST
+  set the \field{setup} field to a valid 8-byte USB SETUP packet as
+  defined in USB 2.0 (\hyperref[intro:USB2]{USB2}) Table 9-2.
+\item For \field{transfer_type} VIRTIO_USB_EP_ISOCHRONOUS, the driver
+  MUST set \field{number_of_packets} to match the number of
+  virtio_usb_iso_packet entries in the request.
+\end{itemize}
+
+\subsection{Device Operation: Device role}\label{sec:Device Types / USB Device / Device Operation: Device role}
+
+In this version of the specification, a device role UDC is
+virtualized as a whole: each virtio-usb device role UDC is exposed to
+and owned by a single guest. Sharing a single physical UDC across
+multiple guests - where each guest owns a distinct function of a
+composite gadget hosted on that UDC - is a separate approach
+currently being explored, and is out of scope for this
+specification.
+
+All command messages are placed into the device command queue by the
+driver and all notifications are placed into the device event queue by
+the device. The following definitions specify the device command and
+event types.
+
+\begin{lstlisting}
+/* device command types */
+#define VIRTIO_USB_CMD_DEV_GET_ENDPOINT_COUNT 0
+#define VIRTIO_USB_CMD_DEV_GET_ENDPOINT_INFO  1
+#define VIRTIO_USB_CMD_DEV_PULLUP             2
+#define VIRTIO_USB_CMD_DEV_VBUS_DRAW          3
+#define VIRTIO_USB_CMD_DEV_EP_ENABLE          4
+#define VIRTIO_USB_CMD_DEV_EP_DISABLE         5
+#define VIRTIO_USB_CMD_DEV_EP_SET_HALT        6
+#define VIRTIO_USB_CMD_DEV_EP_SET_WEDGE       7
+#define VIRTIO_USB_CMD_DEV_CANCEL             8
+#define VIRTIO_USB_CMD_DEV_GET_FRAME_NUMBER   9
+#define VIRTIO_USB_CMD_DEV_SET_SELF_POWERED   10
+
+/* device event types */
+#define VIRTIO_USB_EVT_DEV_BIND         0
+#define VIRTIO_USB_EVT_DEV_DISCONNECTED 1
+#define VIRTIO_USB_EVT_DEV_SETUP        2
+#define VIRTIO_USB_EVT_DEV_RESET        3
+#define VIRTIO_USB_EVT_DEV_SUSPEND      4
+#define VIRTIO_USB_EVT_DEV_RESUME       5
+#define VIRTIO_USB_EVT_DEV_UNBIND       6
+\end{lstlisting}
+
+\paragraph{Device notifications}
+
+Every device role event starts with the \field{code} and \field{port}
+fields. \field{code} selects the layout of the rest of the event:
+VIRTIO_USB_EVT_DEV_BIND uses virtio_usb_dev_bind_event,
+VIRTIO_USB_EVT_DEV_SETUP uses virtio_usb_dev_setup_event, and all
+other events use virtio_usb_dev_event. Because events of all types
+arrive on the same queue, each event buffer has to be large enough for
+the largest of these structures (see
+\nameref{sec:Device Types / USB Device / Device Initialization}).
+
+Generic device notifications consist of a virtio_usb_dev_event
+structure, which uses the following layout structure:
+
+\begin{lstlisting}
+struct virtio_usb_dev_event {
+	le32 code; /* VIRTIO_USB_EVT_DEV_XXX */
+	le16 port; /* Port index */
+	u8 padding[10];
+};
+\end{lstlisting}
+
+The virtio_usb_dev_event structure has the following device-writable
+fields:
+
+\begin{description}
+\item[\field{code}] Indicates the USB device role event type:
+\begin{itemize}
+\item VIRTIO_USB_EVT_DEV_BIND - The USB gadget is to be bound to the
+USB device controller. This event uses virtio_usb_dev_bind_event (see
+\nameref{sec:Device Types / USB Device / Device Operation: Device role / Device Bind and Unbind events}).
+\item VIRTIO_USB_EVT_DEV_DISCONNECTED - The USB gadget has been disconnected
+from the USB host.
+\item VIRTIO_USB_EVT_DEV_SETUP - A USB SETUP packet has been received
+(see \nameref{sec:Device Types / USB Device / Device Operation: Device role / Device Setup event}).
+\item VIRTIO_USB_EVT_DEV_RESET - The USB bus has been reset.
+\item VIRTIO_USB_EVT_DEV_SUSPEND - The USB gadget has been suspended by
+the USB host.
+\item VIRTIO_USB_EVT_DEV_RESUME - The USB gadget has been resumed by the
+USB host.
+\item VIRTIO_USB_EVT_DEV_UNBIND - The USB gadget is unbound from the USB
+device controller (see
+\nameref{sec:Device Types / USB Device / Device Operation: Device role / Device Bind and Unbind events}).
+\end{itemize}
+\item[\field{port}] Indicates the port index that the event applies to.
+\end{description}
+
+\devicenormative{\subparagraph}{Device events}{Device Types / USB Device / Device Operation: Device role / Device events}
+
+\begin{itemize}
+\item The device MUST NOT set undefined event code values.
+\item The device MUST initialize the \field{padding} bytes to 0.
+\item The device MUST set \field{port} to a value from 0 to
+  \field{ports} - 1.
+\end{itemize}
+
+\drivernormative{\subparagraph}{Device events}{Device Types / USB Device / Device Operation: Device role / Device events}
+
+\begin{itemize}
+\item The driver MUST ignore an event whose \field{port} is not less
+  than \field{ports}.
+\item The driver MUST ignore an event whose \field{padding} bytes are
+  not all 0.
+\item The driver MUST ignore an event with an undefined \field{code}.
+\end{itemize}
+
+\paragraph{Device Bind and Unbind events}\label{sec:Device Types / USB Device / Device Operation: Device role / Device Bind and Unbind events}
+
+VIRTIO_USB_EVT_DEV_BIND indicates that the USB gadget is to be bound to
+the USB device controller, and is the first event a driver receives
+for a device role port. VIRTIO_USB_EVT_DEV_UNBIND indicates that the
+USB gadget is to be unbound from the USB device controller, and is the
+last event a driver receives for a device role port before it can be
+rebound with a subsequent VIRTIO_USB_EVT_DEV_BIND event.
+
+A special event notification virtio_usb_dev_bind_event, is sent to the
+USB device role event queue for VIRTIO_USB_EVT_DEV_BIND, using the
+following layout structure:
+
+\begin{lstlisting}
+struct virtio_usb_dev_bind_event {
+	le32 code; /* VIRTIO_USB_EVT_DEV_BIND */
+	le16 port; /* Port index */
+	u8 max_speed; /* VIRTIO_USB_SPEED_XXX */
+	u8 udc_name_prefix[64];
+};
+\end{lstlisting}
+
+virtio_usb_dev_bind_event has the following device-writable fields:
+
+\begin{description}
+\item[\field{code}] Indicates the USB device event type
+(VIRTIO_USB_EVT_DEV_BIND).
+\item[\field{port}] Indicates the port index that the event applies to.
+\item[\field{max_speed}] Indicates the maximum USB speed
+(VIRTIO_USB_SPEED_XXX) that the device role port is capable of
+operating at.
+\item[\field{udc_name_prefix}] A NUL-terminated string used by the
+driver as a prefix when naming the guest-side UDC device instance
+associated with this port. An empty string (a first byte of 0)
+indicates that the driver should choose a default name.
+\end{description}
+
+\devicenormative{\subparagraph}{Device Bind and Unbind events}{Device Types / USB Device / Device Operation: Device role / Device Bind and Unbind events}
+
+\begin{itemize}
+\item The device MUST NOT set \field{max_speed} to a value other than
+VIRTIO_USB_SPEED_LOW, VIRTIO_USB_SPEED_FULL, VIRTIO_USB_SPEED_HIGH,
+VIRTIO_USB_SPEED_SUPER, or VIRTIO_USB_SPEED_SUPER_PLUS.
+\item The device MUST NUL-terminate \field{udc_name_prefix}, including
+when it is empty.
+\item The device MUST NOT send VIRTIO_USB_EVT_DEV_BIND for a port that
+is bound, and MUST NOT send VIRTIO_USB_EVT_DEV_UNBIND for a port that
+is not bound.
+\end{itemize}
+
+\drivernormative{\subparagraph}{Device Bind and Unbind events}{Device Types / USB Device / Device Operation: Device role / Device Bind and Unbind events}
+
+\begin{itemize}
+\item The driver MUST NOT send device role commands for a port before
+receiving a VIRTIO_USB_EVT_DEV_BIND event for that port, or after
+receiving a VIRTIO_USB_EVT_DEV_UNBIND event for that port, until a
+subsequent VIRTIO_USB_EVT_DEV_BIND event is received.
+\item The driver MUST ignore a VIRTIO_USB_EVT_DEV_BIND event for a port
+that is already bound, that is, one for which no
+VIRTIO_USB_EVT_DEV_UNBIND event has been received since the previous
+VIRTIO_USB_EVT_DEV_BIND event.
+\item The driver MUST query the endpoints of the port with
+VIRTIO_USB_CMD_DEV_GET_ENDPOINT_COUNT and
+VIRTIO_USB_CMD_DEV_GET_ENDPOINT_INFO after each
+VIRTIO_USB_EVT_DEV_BIND event, before using the port.
+\item If \field{max_speed} is not one of the values allowed for the
+device, the driver SHOULD assume VIRTIO_USB_SPEED_HIGH.
+\end{itemize}
+
+\paragraph{Device Setup event}\label{sec:Device Types / USB Device / Device Operation: Device role / Device Setup event}
+
+A special event notification virtio_usb_dev_setup_event, is sent to the
+USB device role event queue when a USB SETUP event is received for a USB
+device controller port.
+
+For SET_ADDRESS requests (bRequest = 5), the virtio device programs the
+USB device controller address transparently. The driver completes the
+status stage by sending a zero-length data message for Endpoint 0, as
+required for all zero-wLength SETUP requests.
+
+virtio_usb_dev_setup_event has the following layout structure:
+
+\begin{lstlisting}
+struct virtio_usb_dev_setup_event {
+	le32 code; /* VIRTIO_USB_EVT_DEV_SETUP */
+	le16 port; /* Port index */
+	u8 setup[8]; /* setup packet contents */
+	u8 padding[2];
+};
+\end{lstlisting}
+
+virtio_usb_dev_setup_event has the following device-writable fields:
+
+\begin{description}
+\item[\field{code}] Indicates the USB device event type
+(VIRTIO_USB_EVT_DEV_SETUP).
+\item[\field{port}] Indicates the port index that the event applies to.
+\item[\field{setup}] Contains the setup packet in the raw USB wire
+format defined by USB 2.0 (\hyperref[intro:USB2]{USB2}) Table 9-2.
+The wValue, wIndex, and wLength sub-fields are in little-endian byte
+order.
+\end{description}
+
+\drivernormative{\subparagraph}{Device Setup event}{Device Types / USB Device / Device Operation: Device role / Device Setup event}
+
+\begin{itemize}
+\item If the setup event is processed successfully, the driver MUST send
+a data message on the USB device role data queue for the endpoint zero.
+\item If an error occurs, the driver MUST send a
+VIRTIO_USB_CMD_DEV_EP_SET_HALT command for endpoint zero to the USB
+device role command queue.
+\end{itemize}
+
+\devicenormative{\subparagraph}{Device Setup event}{Device Types / USB Device / Device Operation: Device role / Device Setup event}
+
+\begin{itemize}
+\item The device MUST initialize the \field{padding} bytes to 0.
+\end{itemize}
+
+\paragraph{Device Commands}\label{sec:Device Types / USB Device / Device Operation: Device role / Device Commands}
+
+A device command request has, or consists of, a common header with the
+following layout structure:
+
+\begin{lstlisting}
+struct virtio_usb_dev_cmd_hdr {
+	le32 code; /* VIRTIO_USB_CMD_DEV_XXX */
+	le16 port; /* Port index */
+	le16 endpoint; /* Endpoint ID */
+};
+\end{lstlisting}
+
+The request contains the following device-readable fields:
+
+\begin{description}
+
+\item[\field{code}]
+Specifies a USB device role command type (VIRTIO_USB_CMD_DEV_XXX).
+
+\item[\field{port}]
+Specifies the destination port index.
+
+\item[\field{endpoint}]
+Specifies the target endpoint. Bits 6:0 specify the endpoint ID and
+bit 7 specifies the direction (VIRTIO_USB_EP_DIR_IN or
+VIRTIO_USB_EP_DIR_OUT). Bits 15:8 are reserved and MUST be set to 0.
+For commands that do not target an endpoint, the driver sets this
+field to 0 and the device ignores it.
+\end{description}
+
+The endpoint ID is the index of the endpoint's entry in the array
+returned by VIRTIO_USB_CMD_DEV_GET_ENDPOINT_INFO. Endpoint ID 0 is
+the default control endpoint. The endpoint ID is independent of the
+endpoint number that the function assigns in \field{bEndpointAddress}
+of its endpoint descriptors. For endpoint ID 0, the direction bit
+follows the direction bit of \field{bmRequestType} of the SETUP packet
+currently being handled. For other endpoints, it follows
+\field{bEndpointAddress} of the descriptor passed with
+VIRTIO_USB_CMD_DEV_EP_ENABLE.
+
+Device role commands fall into two categories:
+
+\begin{enumerate}
+
+\item Endpoint management commands - These commands are essential for
+managing USB endpoints.
+
+\begin{itemize}
+\item VIRTIO_USB_CMD_DEV_GET_ENDPOINT_COUNT - Retrieves the number of
+available USB device controller endpoints.
+\item VIRTIO_USB_CMD_DEV_GET_ENDPOINT_INFO - Provides detailed
+information about the endpoints.
+\item VIRTIO_USB_CMD_DEV_EP_ENABLE - Enables a specified endpoint.
+\item VIRTIO_USB_CMD_DEV_EP_DISABLE - Disables a specified endpoint.
+\item VIRTIO_USB_CMD_DEV_EP_SET_HALT - Sets or clears a halt condition on
+a specific endpoint.
+\item VIRTIO_USB_CMD_DEV_EP_SET_WEDGE - Wedges an endpoint, preventing
+further data transfers until the condition is cleared.
+\end{itemize}
+
+\item Device Control Commands - Commands which are needed for managing
+USB device role functionality.
+
+\begin{itemize}
+\item VIRTIO_USB_CMD_DEV_PULLUP -  Controls the pull-up resistor on the
+USB device controller.
+\item VIRTIO_USB_CMD_DEV_GET_FRAME_NUMBER - Retrieves the current frame
+number from the USB device controller.
+\item VIRTIO_USB_CMD_DEV_VBUS_DRAW - Sets the amount of current the USB
+device will draw from the USB bus.
+\item VIRTIO_USB_CMD_DEV_SET_SELF_POWERED - Configures the USB device
+controller as self-powered or bus-powered.
+\item VIRTIO_USB_CMD_DEV_CANCEL - Cancels a previously submitted data
+request.
+\end{itemize}
+\end{enumerate}
+
+Device commands which set a value use the following layout structure:
+
+\begin{lstlisting}
+struct virtio_usb_dev_cmd_set_value {
+	struct virtio_usb_dev_cmd_hdr hdr;
+	le32 value;
+	le32 padding;
+};
+\end{lstlisting}
+
+The request contains the following device-readable fields:
+
+\begin{description}
+\item[\field{hdr}] Specifies the command header with command code, port
+ID and endpoint ID.
+\item[\field{value}] Specifies value specific to the command.
+\end{description}
+
+\drivernormative{\subparagraph}{Device Commands}{Device Types / USB Device / Device Operation: Device role / Device Commands}
+
+The driver MUST initialize the \field{padding} bytes to 0.
+
+\paragraph{VIRTIO_USB_CMD_DEV_GET_ENDPOINT_COUNT}
+
+This command queries the number of endpoints supported by the USB device
+controller.
+
+The request consists of virtio_usb_dev_cmd_hdr structure. The response
+consists of the virtio_usb_dev_ep_count with the following layout
+structure:
+
+\begin{lstlisting}
+struct virtio_usb_dev_ep_count {
+	struct virtio_usb_cmd_status status;
+	le32 count;
+};
+\end{lstlisting}
+
+The structure contains the following device-writable fields:
+
+\begin{description}
+\item[\field{status}] Indicates the status of the operation.
+\item[\field{count}] Indicates the total number of endpoints available
+on the USB device controller.
+\end{description}
+
+\drivernormative{\subparagraph}{Get Endpoint Count}{Device Types / USB Device / Device Operation: Device role / Get Endpoint Count}
+
+\begin{itemize}
+\item The driver MUST NOT send this command for a port before
+  receiving a VIRTIO_USB_EVT_DEV_BIND event for that port.
+\item The driver MUST treat a \field{count} of 0 as a failure of the
+  command.
+\end{itemize}
+
+\devicenormative{\subparagraph}{Get Endpoint Count}{Device Types / USB Device / Device Operation: Device role / Get Endpoint Count}
+
+If the \field{code} of \field{status} is VIRTIO_USB_S_OK, the device
+MUST set \field{count} to a value from 1 to 128, counting the default
+control endpoint.
+
+\paragraph{VIRTIO_USB_CMD_DEV_GET_ENDPOINT_INFO}
+
+This command queries detailed information about the available endpoints
+supported by the USB device controller.
+
+The request consists of virtio_usb_dev_cmd_hdr structure.
+(see \nameref{sec:Device Types / USB Device / Device Operation: Device role / Device Commands}).
+
+The response consists of virtio_usb_cmd_status followed by an array of
+virtio_usb_dev_ep_info structures. The array contains exactly N
+elements, where N is the value of the \field{count} field returned by
+the most recent successful VIRTIO_USB_CMD_DEV_GET_ENDPOINT_COUNT
+command.
+
+virtio_usb_dev_ep_info has the following layout structure:
+
+\begin{lstlisting}
+struct virtio_usb_dev_ep_info {
+	le16 types; /* supported type bit map (1 << VIRTIO_USB_EP_XXX) */
+	le16 directions; /* supported direction bit map (1 << VIRTIO_USB_DIR_XXX) */
+	le16 maxpacket_limit;
+	le16 max_streams;
+	u8 name[16];
+};
+\end{lstlisting}
+The structure contains the following device-writable fields:
+
+\begin{description}
+\item[\field{types}] Indicates a bit map representing the supported
+endpoint types. Each bit corresponds to a specific endpoint type,
+defined by VIRTIO_USB_EP_XXX. These use the same values as the
+\field{transfer_type} field in virtio_usb_request, as USB endpoint
+type and transfer type are equivalent (USB 2.0
+(\hyperref[intro:USB2]{USB2}) Table 9-13, \field{bmAttributes[1:0]}).
+\item[\field{directions}] Indicates a bit map representing the supported
+data transfer directions. Each bit corresponds to a specific direction,
+defined by VIRTIO_USB_DIR_XXX.
+\item[\field{maxpacket_limit}] Indicates the maximum packet size that
+the endpoint can handle.
+\item[\field{max_streams}] Reserved for bulk streams, which are not
+supported in this version of the specification. Set to 0.
+\item[\field{name}] Indicates the human-readable name of the USB device
+controller endpoint.
+\end{description}
+
+\drivernormative{\subparagraph}{Get Endpoint Info}{Device Types / USB Device / Device Operation: Device role / Get Endpoint Info}
+
+The driver MUST NOT send this command before getting the available
+number of endpoints using VIRTIO_USB_CMD_DEV_GET_ENDPOINT_COUNT command.
+
+\devicenormative{\subparagraph}{Get Endpoint Info}{Device Types / USB Device / Device Operation: Device role / Get Endpoint Info}
+
+\begin{itemize}
+\item The device MUST NOT set undefined values in \field{types} or
+  \field{directions}.
+\item The device MUST return exactly \field{count} virtio_usb_dev_ep_info
+  entries in the response, where \field{count} is the value from the
+  most recent successful VIRTIO_USB_CMD_DEV_GET_ENDPOINT_COUNT response
+  for the same port.
+\item The device MUST describe the default control endpoint in the
+  first entry (endpoint ID 0), with VIRTIO_USB_EP_CONTROL set in
+  \field{types}.
+\item The device MUST set \field{max_streams} to 0.
+\end{itemize}
+
+\paragraph{VIRTIO_USB_CMD_DEV_PULLUP}
+
+This command enables or disables data line pullup on the USB device
+controller. The request consists of virtio_usb_dev_cmd_set_value
+structure
+(see \nameref{sec:Device Types / USB Device / Device Operation: Device role / Device Commands}).
+The \field{value} field specifies whether to enable or disable the pullup.
+
+The response consists of virtio_usb_cmd_status structure indicating the result.
+
+\devicenormative{\subparagraph}{PULLUP command}{Device Types / USB Device / Device Operation: Device role / PULLUP command}
+
+\begin{itemize}
+\item When \field{value} is non-zero, the device MUST assert the USB
+  data line pullup, making the device visible on the bus.
+\item When \field{value} is zero, the device MUST deassert the pullup,
+  disconnecting the device from the bus.
+\end{itemize}
+
+\paragraph{VIRTIO_USB_CMD_DEV_VBUS_DRAW}
+
+Sets the amount of current the USB device will draw from the USB bus.
+The request consists of virtio_usb_dev_cmd_set_value structure
+(see \nameref{sec:Device Types / USB Device / Device Operation: Device role / Device Commands}).
+The \field{value} field specifies the current draw in milliamperes.
+
+The response consists of virtio_usb_cmd_status structure indicating the
+result.
+
+\devicenormative{\subparagraph}{VBUS Draw command}{Device Types / USB Device / Device Operation: Device role / VBUS Draw command}
+
+\begin{itemize}
+\item The device MUST configure the USB device controller to draw no
+  more than \field{value} milliamperes from VBUS.
+\end{itemize}
+
+\paragraph{VIRTIO_USB_CMD_DEV_SET_SELF_POWERED}
+
+Configures the USB device to indicate it as self-powered or bus-powered.
+The request consists of virtio_usb_dev_cmd_set_value structure
+(see \nameref{sec:Device Types / USB Device / Device Operation: Device role / Device Commands}).
+
+The \field{value} field specifies the power source:
+\begin{itemize}
+\item A non-zero value indicates that the USB device is self-powered.
+\item A value of zero indicates that the USB device is bus-powered.
+\end{itemize}
+
+The response consists of virtio_usb_cmd_status structure indicating the
+result.
+
+\devicenormative{\subparagraph}{Set Self Powered command}{Device Types / USB Device / Device Operation: Device role / Set Self Powered command}
+
+\begin{itemize}
+\item When \field{value} is non-zero, the device MUST report self-powered
+  status in the USB GET\_STATUS response.
+\item When \field{value} is zero, the device MUST report bus-powered
+  status in the USB GET\_STATUS response.
+\end{itemize}
+
+\paragraph{VIRTIO_USB_CMD_DEV_GET_FRAME_NUMBER}
+
+Retrieves the current frame number from the USB device controller.
+The request consists of virtio_usb_dev_cmd_hdr structure.
+(see \nameref{sec:Device Types / USB Device / Device Operation: Device role / Device Commands})
+
+The response consists of virtio_usb_dev_frame_number which has
+following layout structure:
+
+\begin{lstlisting}
+struct virtio_usb_dev_frame_number {
+	struct virtio_usb_cmd_status status;
+	le32 frame_number;
+};
+\end{lstlisting}
+
+The structure contains the following device-writable fields:
+
+\begin{description}
+\item[\field{status}] Indicates the result of the operation.
+\item[\field{frame_number}] Indicates the current USB SOF frame number
+as reported by the USB device controller, using an 11-bit counter
+(0--2047) that wraps to 0 after reaching 2047.
+\end{description}
+
+\devicenormative{\subparagraph}{Device Get Frame number command}{Device Types / USB Device / Device Operation: Device role / Device Get Frame number command}
+
+If the \field{code} of \field{status} field in the
+virtio_usb_dev_frame_number is VIRTIO_USB_S_OK, the device MUST
+set \field{frame_number} of virtio_usb_dev_frame_number to
+current frame number reported by the USB device controller.
+
+\paragraph{VIRTIO_USB_CMD_DEV_CANCEL}
+
+A special command message is used to cancel a data request which has
+been sent through the device role data queue.
+
+The request part uses the following structure definition:
+
+\begin{lstlisting}
+struct virtio_usb_dev_cmd_cancel {
+	struct virtio_usb_dev_cmd_hdr hdr; /* .code = VIRTIO_USB_CMD_DEV_CANCEL */
+	le64 tag;
+};
+\end{lstlisting}
+
+The request contains the following device-readable fields:
+
+\begin{description}
+\item[\field{hdr}] Specifies the command header with command code, port
+ID and endpoint ID.
+\item[\field{tag}] Specifies the unique identifier of the data message
+to be cancelled.
+\end{description}
+
+The response consists of the virtio_usb_cmd_status structure, which
+includes the status code indicating the result of the cancellation
+attempt, success is indicated by VIRTIO_USB_S_OK, and specific error
+code in case of error.
+
+\devicenormative{\subparagraph}{Device Cancel command}{Device Types / USB Device / Device Operation: Device role / Device Cancel command}
+
+If the data request for the specified \field{tag} has not yet completed
+in the device, the device MUST complete it with returning data response
+virtio_usb_response with field \field{status} set to
+VIRTIO_USB_S_ERR_CANCELLED, before completing the cancel command.
+If the data request for the specified \field{tag} is not found or has
+already completed, the device MUST set the cancel response
+\field{status} to VIRTIO_USB_S_OK.
+
+
+\paragraph{VIRTIO_USB_CMD_DEV_EP_ENABLE}
+
+Enables a specific endpoint in the USB device controller.
+
+The request consists of virtio_usb_dev_cmd_hdr, followed by a 9-byte
+endpoint descriptor, optionally followed by a 6-byte SuperSpeed
+Endpoint Companion descriptor:
+
+\begin{lstlisting}
+struct virtio_usb_dev_ep_desc {
+	u8 bLength;
+	u8 bDescriptorType;
+	u8 bEndpointAddress;
+	u8 bmAttributes;
+	le16 wMaxPacketSize;
+	u8 bInterval;
+	u8 bRefresh;
+	u8 bSynchAddress;
+};
+
+struct virtio_usb_dev_ss_ep_comp_desc {
+	u8 bLength;
+	u8 bDescriptorType;
+	u8 bMaxBurst;
+	u8 bmAttributes;
+	le16 wBytesPerInterval;
+};
+\end{lstlisting}
+
+The first seven bytes of virtio_usb_dev_ep_desc are the standard
+endpoint descriptor defined in USB 2.0 (\hyperref[intro:USB2]{USB2})
+Table 9-13. \field{bRefresh} and \field{bSynchAddress} are the audio
+class extension of that descriptor and are meaningful only when
+\field{bLength} is 9; otherwise they are 0.
+\field{bEndpointAddress} is the address that the function uses on the
+USB bus. It is independent of the endpoint ID in the
+\field{endpoint} field of the command header.
+
+virtio_usb_dev_ss_ep_comp_desc is the SuperSpeed Endpoint Companion
+descriptor defined in USB 3.2 (\hyperref[intro:USB3.2]{USB3.2})
+Table 9-27. The device determines whether it is present from the
+length of the device-readable part of the request.
+
+The response consists of virtio_usb_cmd_status structure indicating the
+result of the command.
+
+\drivernormative{\subparagraph}{Endpoint Enable}{Device Types / USB Device / Device Operation: Device role / Endpoint Enable}
+
+\begin{itemize}
+\item The driver MUST NOT send this command for endpoint ID 0.
+\item The driver MUST NOT send this command for an endpoint that is
+  already enabled.
+\item The driver MUST set \field{bDescriptorType} of
+  virtio_usb_dev_ep_desc to 5 (ENDPOINT).
+\item The driver MUST append virtio_usb_dev_ss_ep_comp_desc if the
+  gadget operates at VIRTIO_USB_SPEED_SUPER or higher.
+\item The driver MUST set \field{bLength} of
+  virtio_usb_dev_ss_ep_comp_desc to 6, \field{bDescriptorType} to 48
+  (SUPERSPEED_USB_ENDPOINT_COMPANION) and \field{bMaxBurst} to a value
+  no greater than 15.
+\end{itemize}
+
+\devicenormative{\subparagraph}{Endpoint Enable}{Device Types / USB Device / Device Operation: Device role / Endpoint Enable}
+
+\begin{itemize}
+\item The device MUST configure the endpoint according to the
+  descriptors before completing the command with VIRTIO_USB_S_OK.
+\item The device MUST complete the command with
+  VIRTIO_USB_S_ERR_BAD_MSG if the descriptors are invalid or not
+  supported by the endpoint, as given in the endpoint's
+  virtio_usb_dev_ep_info entry.
+\item The device MUST ignore virtio_usb_dev_ss_ep_comp_desc if the
+  gadget operates below VIRTIO_USB_SPEED_SUPER.
+\end{itemize}
+
+\paragraph{VIRTIO_USB_CMD_DEV_EP_DISABLE}
+
+Disables a specific endpoint in the USB device controller.
+
+The request consists of virtio_usb_dev_cmd_hdr structure, which
+identifies the target port and endpoint to be disabled.
+
+The response consists of virtio_usb_cmd_status structure, which indicates
+the result of the command execution.
+
+\devicenormative{\subparagraph}{Endpoint Disable}{Device Types / USB Device / Device Operation: Device role / Endpoint Disable}
+
+The device MUST complete all pending data messages for the specified
+endpoint before completing this command.
+
+\paragraph{VIRTIO_USB_CMD_DEV_EP_SET_HALT}
+
+Sets or clears a halt condition on a specific endpoint in the USB device
+controller. The request consists of virtio_usb_dev_cmd_set_value
+structure
+(see \nameref{sec:Device Types / USB Device / Device Operation: Device role / Device Commands}).
+
+The response consists of virtio_usb_cmd_status structure, which indicates
+the result of the command execution.
+
+\devicenormative{\subparagraph}{Endpoint Set Halt command}{Device Types / USB Device / Device Operation: Device role / Endpoint Set Halt command}
+
+\begin{itemize}
+\item When \field{value} is non-zero, the device MUST set a STALL
+  condition on the specified endpoint.
+\item When \field{value} is zero, the device MUST clear the STALL
+  condition on the specified endpoint.
+\item The device MUST return VIRTIO_USB_S_ERR_BAD_MSG for isochronous
+  endpoints.
+\end{itemize}
+
+\paragraph{VIRTIO_USB_CMD_DEV_EP_SET_WEDGE}
+
+This command sets the wedge condition on a specific endpoint of the USB
+device controller. The request consists of virtio_usb_dev_cmd_hdr
+structure, which identifies the target port and endpoint.
+
+The response consists of virtio_usb_cmd_status structure, which
+indicates the result of the command execution.
+
+\devicenormative{\subparagraph}{Endpoint Set Wedge command}{Device Types / USB Device / Device Operation: Device role / Endpoint Set Wedge command}
+
+\begin{itemize}
+\item The device MUST set a persistent STALL condition on the endpoint
+  that is not cleared by a ClearFeature(HALT) request from the USB host.
+\item The device MUST return VIRTIO_USB_S_ERR_BAD_MSG for isochronous
+  endpoints.
+\end{itemize}
+
+\subsection{Device Operation: Role switch}\label{sec:Device Types / USB Device / Device Operation: Role switch}
+
+If both VIRTIO_USB_F_HOST and VIRTIO_USB_F_DEVICE are negotiated, each
+port is either in the USB host role or in the USB device role, and the
+driver learns which one with VIRTIO_USB_CMD_ROLE_GET. A port that
+supports role switching can change its role, either at the request of
+the driver (VIRTIO_USB_CMD_ROLE_SET) or on its own, for example because
+of a cable change. The device reports each role change with
+VIRTIO_USB_EVT_ROLE_CHANGE.
+
+The driver places all role commands into commandq(role), and the
+device places all role events into eventq(role).
+
+\begin{lstlisting}
+/* Role command codes */
+#define VIRTIO_USB_CMD_ROLE_GET 0
+#define VIRTIO_USB_CMD_ROLE_SET 1 /* requires VIRTIO_USB_F_SWITCH_ROLE */
+
+/* USB roles */
+#define VIRTIO_USB_ROLE_HOST   0
+#define VIRTIO_USB_ROLE_DEVICE 1
+
+/* Role event codes */
+#define VIRTIO_USB_EVT_ROLE_CHANGE 0
+\end{lstlisting}
+
+\paragraph{Role commands}
+
+All role commands start with the following header:
+
+\begin{lstlisting}
+struct virtio_usb_role_cmd_hdr {
+	le32 code; /* VIRTIO_USB_CMD_ROLE_XXX */
+	le32 port; /* Port index */
+};
+\end{lstlisting}
+
+\begin{description}
+\item[\field{code}] The command code (VIRTIO_USB_CMD_ROLE_XXX).
+\item[\field{port}] The port the command applies to, in the range 0 to
+  \field{ports} - 1.
+\end{description}
+
+\subparagraph{VIRTIO_USB_CMD_ROLE_GET}
+
+This command returns the current role of a port and the roles the port
+supports.
+
+The request is a struct virtio_usb_role_cmd_hdr. The response has the
+following layout:
+
+\begin{lstlisting}
+struct virtio_usb_role_info {
+	struct virtio_usb_cmd_status status;
+	le32 role;           /* VIRTIO_USB_ROLE_XXX */
+	le32 supported_role; /* bitmask of VIRTIO_USB_F_XXX bit numbers */
+};
+\end{lstlisting}
+
+\begin{description}
+\item[\field{status}] See the virtio_usb_cmd_status type description in
+  \nameref{sec:Device Types / USB Device / Device Operation: Host role / Host commands}.
+\item[\field{role}] The current role of the port: VIRTIO_USB_ROLE_HOST
+  or VIRTIO_USB_ROLE_DEVICE.
+\item[\field{supported_role}] The roles the port supports. Bit
+  (1 << VIRTIO_USB_F_HOST) is set if the port can be a USB host, bit
+  (1 << VIRTIO_USB_F_DEVICE) if it can be a USB device, and bit
+  (1 << VIRTIO_USB_F_SWITCH_ROLE) if it can switch between the two.
+\end{description}
+
+\drivernormative{\subparagraph}{Role Get command}{Device Types / USB Device / Device Operation: Role switch / Role Get command}
+
+\begin{itemize}
+\item The driver MUST set \field{code} to VIRTIO_USB_CMD_ROLE_GET.
+\item The driver MUST ignore \field{role} and \field{supported_role}
+  if \field{status} is not VIRTIO_USB_S_OK.
+\end{itemize}
+
+\devicenormative{\subparagraph}{Role Get command}{Device Types / USB Device / Device Operation: Role switch / Role Get command}
+
+\begin{itemize}
+\item On success, the device MUST set \field{status} to
+  VIRTIO_USB_S_OK and MUST set \field{role} to VIRTIO_USB_ROLE_HOST or
+  VIRTIO_USB_ROLE_DEVICE.
+\item On failure, the device MUST set \field{status} to an error code.
+\item The device MUST NOT set the (1 << VIRTIO_USB_F_SWITCH_ROLE) bit
+  in \field{supported_role} if VIRTIO_USB_F_SWITCH_ROLE is not
+  negotiated.
+\end{itemize}
+
+\subparagraph{VIRTIO_USB_CMD_ROLE_SET}
+
+This command sets the role of a port that supports role switching. The
+request has the following layout:
+
+\begin{lstlisting}
+struct virtio_usb_role_set {
+	struct virtio_usb_role_cmd_hdr hdr;
+	le32 role; /* VIRTIO_USB_ROLE_XXX */
+};
+\end{lstlisting}
+
+\begin{description}
+\item[\field{hdr}] The command header, with \field{hdr.code} set to
+  VIRTIO_USB_CMD_ROLE_SET.
+\item[\field{role}] The target role: VIRTIO_USB_ROLE_HOST or
+  VIRTIO_USB_ROLE_DEVICE.
+\end{description}
+
+The response is a struct virtio_usb_cmd_status.
+
+The command names the target role rather than toggling the role, so it
+is idempotent: if the port is already in the target role, it succeeds
+without doing anything. The device finishes the role change before it
+sends the response, so after a successful response
+VIRTIO_USB_CMD_ROLE_GET returns the new role.
+
+\drivernormative{\subparagraph}{Role Set command}{Device Types / USB Device / Device Operation: Role switch / Role Set command}
+
+\begin{itemize}
+\item The driver MUST NOT send VIRTIO_USB_CMD_ROLE_SET if
+  VIRTIO_USB_F_SWITCH_ROLE is not negotiated.
+\item The driver MUST NOT send VIRTIO_USB_CMD_ROLE_SET for a port whose
+  \field{supported_role}, as returned by VIRTIO_USB_CMD_ROLE_GET, does
+  not have the (1 << VIRTIO_USB_F_SWITCH_ROLE) bit set.
+\item The driver MUST set \field{role} to VIRTIO_USB_ROLE_HOST or
+  VIRTIO_USB_ROLE_DEVICE.
+\item The driver SHOULD complete or cancel all outstanding transfers of
+  the port's current role before sending this command.
+\item If the response is not VIRTIO_USB_S_OK, the driver SHOULD send
+  VIRTIO_USB_CMD_ROLE_GET to learn the current role of the port.
+\end{itemize}
+
+\devicenormative{\subparagraph}{Role Set command}{Device Types / USB Device / Device Operation: Role switch / Role Set command}
+
+\begin{itemize}
+\item The device MUST finish the role change before it sends the
+  response.
+\item If the port is already in the requested role, the device MUST
+  set \field{status} to VIRTIO_USB_S_OK and MUST NOT change the state
+  of the port.
+\item The device MUST set \field{status} to an error code if
+  \field{role} is not a valid role, or if the port does not support
+  role switching and is not already in \field{role}.
+\end{itemize}
+
+\paragraph{Role events}
+
+The device reports role events on eventq(role) with the following
+structure:
+
+\begin{lstlisting}
+struct virtio_usb_role_event {
+	le32 code; /* VIRTIO_USB_EVT_ROLE_XXX */
+	le32 port; /* Port index */
+};
+\end{lstlisting}
+
+\begin{description}
+\item[\field{code}] The event code (VIRTIO_USB_EVT_ROLE_XXX).
+\item[\field{port}] The port the event applies to.
+\end{description}
+
+\subparagraph{VIRTIO_USB_EVT_ROLE_CHANGE}
+
+The role of \field{port} has changed. The event carries no new role;
+the driver sends VIRTIO_USB_CMD_ROLE_GET to read it. Because the role
+change caused by VIRTIO_USB_CMD_ROLE_SET is already complete when the
+command response arrives, the event that follows it is redundant, and
+the driver can handle it the same way as any other role change.
+
+\devicenormative{\subparagraph}{Role events}{Device Types / USB Device / Device Operation: Role switch / Role events}
+
+\begin{itemize}
+\item The device MUST NOT use event codes other than
+  VIRTIO_USB_EVT_ROLE_CHANGE.
+\item The device MUST send VIRTIO_USB_EVT_ROLE_CHANGE whenever the role
+  of a port changes, whether because of VIRTIO_USB_CMD_ROLE_SET or for
+  any other reason.
+\item The device MUST NOT send VIRTIO_USB_EVT_ROLE_CHANGE for a port
+  that does not support role switching.
+\end{itemize}
+
+\drivernormative{\subparagraph}{Role events}{Device Types / USB Device / Device Operation: Role switch / Role events}
+
+\begin{itemize}
+\item On VIRTIO_USB_EVT_ROLE_CHANGE, the driver MUST send
+  VIRTIO_USB_CMD_ROLE_GET for \field{port} to learn its new role.
+\item The driver MUST ignore an event with an unknown \field{code} or
+  with \field{port} out of range.
+\end{itemize}
diff --git a/device-types/usb/device-conformance.tex b/device-types/usb/device-conformance.tex
new file mode 100644
index 0000000..2015262
--- /dev/null
+++ b/device-types/usb/device-conformance.tex
@@ -0,0 +1,31 @@
+\conformance{\subsection}{USB Device Conformance}\label{sec:Conformance / Device Conformance / USB Device Conformance}
+
+A USB device MUST conform to the following normative statements:
+
+\begin{itemize}
+\item \ref{devicenormative:Device Types / USB Device / Virtqueues}
+\item \ref{devicenormative:Device Types / USB Device / Feature bits / Feature bit requirements}
+\item \ref{devicenormative:Device Types / USB Device / Device configuration layout}
+\item \ref{devicenormative:Device Types / USB Device / Device Initialization}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Data queues}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Host role / Host Notifications}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Host role / Host commands}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Host role / Host Cancel command}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Device role / Device events}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Device role / Device Bind and Unbind events}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Device role / Device Setup event}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Device role / Get Endpoint Count}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Device role / Get Endpoint Info}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Device role / Device Get Frame number command}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Device role / Device Cancel command}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Device role / Endpoint Enable}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Device role / Endpoint Disable}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Device role / PULLUP command}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Device role / VBUS Draw command}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Device role / Set Self Powered command}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Device role / Endpoint Set Halt command}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Device role / Endpoint Set Wedge command}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Role switch / Role Get command}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Role switch / Role Set command}
+\item \ref{devicenormative:Device Types / USB Device / Device Operation: Role switch / Role events}
+\end{itemize}
diff --git a/device-types/usb/driver-conformance.tex b/device-types/usb/driver-conformance.tex
new file mode 100644
index 0000000..e946ac1
--- /dev/null
+++ b/device-types/usb/driver-conformance.tex
@@ -0,0 +1,23 @@
+\conformance{\subsection}{USB Driver Conformance}\label{sec:Conformance / Driver Conformance / USB Driver Conformance}
+
+A USB driver MUST conform to the following normative statements:
+
+\begin{itemize}
+\item \ref{drivernormative:Device Types / USB Device / Virtqueues}
+\item \ref{drivernormative:Device Types / USB Device / Feature bits / Feature bit requirements}
+\item \ref{drivernormative:Device Types / USB Device / Device configuration layout}
+\item \ref{drivernormative:Device Types / USB Device / Device Initialization}
+\item \ref{drivernormative:Device Types / USB Device / Device Operation: Data queues}
+\item \ref{drivernormative:Device Types / USB Device / Device Operation: Host role / Host Notifications}
+\item \ref{drivernormative:Device Types / USB Device / Device Operation: Host role}
+\item \ref{drivernormative:Device Types / USB Device / Device Operation: Device role / Device events}
+\item \ref{drivernormative:Device Types / USB Device / Device Operation: Device role / Device Bind and Unbind events}
+\item \ref{drivernormative:Device Types / USB Device / Device Operation: Device role / Device Setup event}
+\item \ref{drivernormative:Device Types / USB Device / Device Operation: Device role / Device Commands}
+\item \ref{drivernormative:Device Types / USB Device / Device Operation: Device role / Get Endpoint Count}
+\item \ref{drivernormative:Device Types / USB Device / Device Operation: Device role / Get Endpoint Info}
+\item \ref{drivernormative:Device Types / USB Device / Device Operation: Device role / Endpoint Enable}
+\item \ref{drivernormative:Device Types / USB Device / Device Operation: Role switch / Role Get command}
+\item \ref{drivernormative:Device Types / USB Device / Device Operation: Role switch / Role Set command}
+\item \ref{drivernormative:Device Types / USB Device / Device Operation: Role switch / Role events}
+\end{itemize}
diff --git a/introduction.tex b/introduction.tex
index 9a9cbde..02db7cc 100644
--- a/introduction.tex
+++ b/introduction.tex
@@ -113,6 +113,12 @@ \section{Normative References}\label{sec:Normative References}
 	\phantomsection\label{intro:SEC1}\textbf{[SEC1]} &
     Standards for Efficient Cryptography Group(SECG), ``SEC1: Elliptic Cureve Cryptography'', Version 1.0, September 2000.
 	\newline\url{https://www.secg.org/sec1-v2.pdf}\\
+	\phantomsection\label{intro:USB2}\textbf{[USB2]} &
+	Universal Serial Bus Revision 2.0 Specification,
+	\newline\url{https://www.usb.org/document-library/usb-20-specification}\\
+	\phantomsection\label{intro:USB3.2}\textbf{[USB3.2]} &
+	Universal Serial Bus Revision 3.2 Specification,
+	\newline\url{https://www.usb.org/document-library/usb-32-revision-11-june-2022}\\
 
 	\phantomsection\label{intro:rfc2784}\textbf{[RFC2784]} &
     Generic Routing Encapsulation. This protocol is only specified for IPv4 and used as either the payload or delivery protocol.
-- 
2.49.0

