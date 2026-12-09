Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841340;
	b=Lgm5gf2u938vFKnQO/30Ilx+J273J0L6UuP50OrnAnKQi7YbTgMLwp1/ECx+XuMO5jeX
	 5qOYpVe8dCo0AWUdySxK+iW9RPSd8Nzq0TlfbS3XEaisIpON56tGjUTcbCYGeixT0vANu
	 K3rSSXjp73oTr4wRUkd/lBfdilP5S5TOMoaC3V42EInHoUzilLEQQ4tBvYRmUVAaVuu7x
	 liBqGNVtitXBuVFd8o7fsMdtLWX+Qqet8ECW2/rbBc0ZatDcYrbf3XNppw2DFe0Z210nK
	 FhWuYa5G4c3w1mmhGOt8FvOz2ikdtEyCyLkXNfSkxmHFV3CxeidYjjZ9XyS2el1Ofjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841340;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=56zpJ8dY7cI5zHGhpQzUXkdIT2q+lkAOv2zOibGb/SI=;
	b=H2i0wZZte+/490chsy2v+QwlvMkFSjbP3aiXVMgD0oQ5abnC+jIChcffwF0eyUx0P4lg
	 fX2G5kEx9NjrT//LYtBHLUFXI48qnB5DzFt8yDPM4CZU+ZmiLZdkaK2Wazuur9ZPsAzHK
	 UxbVEwcPgnRW/AnNr+D30eSB7cfMkJ77V4x/xbT7JBmFl9GDxHX4tcfiRz+ehCBz7lRv2
	 MkVSO2mNgkTB+WmZA+b5F3fSmGg9RfOJEtXsPmgm0BuRdmi2kJEI9HOmK5YVpzgDNVJXO
	 XWJSDeWbSJ18PSZ/X+O2TO6mRWArMk6BXzDzUT5SJ/f3vXnMPQRzlS8TlmDNNlTI52Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=as3tDukx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BalObzeH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1465C606A687
	for <virtio-comment@lists.linux.dev>; Wed,  9 Dec 2026 18:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1465C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=as3tDukx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BalObzeH
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FsMii3088653
	for <virtio-comment@lists.linux.dev>; Wed, 9 Dec 2026 18:35:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=56zpJ8dY7cI5zHGhpQzUXkdI
	T2q+lkAOv2zOibGb/SI=; b=as3tDukxtA6QkWLlCcKFqRXFLPTdinp4VJaZs1Kl
	GZDWlipjnWx4A+BvKFyE5PHHufSyBqS4R+psUol0AM25WWgmFTn3Xdx7suVwicJI
	yqkpoco9BCezLgCWrSxM4QDggL6GhBTqpVwicY3Pxwz3HdMqQA5bh9xMpplOwJ7F
	mLVhI+jVvkiQj7zAmiN1URYaJfCkQPMomzzSwCAc6U5X0xSJkPVk6Rfpg5Q+BbKA
	WpQMCmR0Tx8yrsDS/wxcZy7BSGZ8l4SAZ0EZYZtrpf1hY9dZBp18jUmOXNNP3jun
	h0XcnGMEQo9GTFZZdVNGld/wNi6j9BeH3sMJW65VO5ZKUw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173uap3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtio-comment@lists.linux.dev>; Wed, 09 Dec 2026 18:35:38 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9905fc56b60so99099241.1
        for <virtio-comment@lists.linux.dev>; Wed, 09 Dec 2026 10:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841338; x=1797446138; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=56zpJ8dY7cI5zHGhpQzUXkdIT2q+lkAOv2zOibGb/SI=;
        b=BalObzeHwma7pjwjenr7B+Vh/3TNN37YxiK/Pk/+BL5B5vE0lwMOXqwx8ZFHlsmaA4
         FBsrtC9607tXBfqdR3L+uEujxH1yxr6cQzwkkC5dEc4vGOkY+mXl82MIzSGX7VLKuers
         0Lxe9gLEH+07Pf+suBTyO1NHEH+V6HlW804dlpQowbV0Gg1a09pJUKsMGaP8B1qc2JpG
         PG9ibuaVfJ4rQ+L0pj7RIhhBAd3MbiVBaD2Wdh8PvOLDGePwi66u/AWO/qGNhOTq8tLt
         IgAGRCUIyIw83TnJcUEe4/8JaPO5fPOLKujV618HeRQd49++efYe7fcPp+XhV0UHP1A/
         DlFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841338; x=1797446138;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=56zpJ8dY7cI5zHGhpQzUXkdIT2q+lkAOv2zOibGb/SI=;
        b=gab4woH98pLJnsD+Eu9peHxp+OS1TWWDvfg7nNy4eY+prm+neiqgRXnqgLDVruWQMv
         mRjU+XzPFAjYKgZ8WIIxsHcaiwOl4okZY/BkZC40k9h6SGJKapuT3OJW1ZsxSROZZ837
         ZjVVZLq+8I94yplHGeWLf1D4oUEngCOUuKFMr+WJ0hKYxHQeix2v7e5T+eFisvuA4DdT
         RcIcLCyGCmcRWd5eGQ1v7fKaxNKNZ7QTqp3P/z0h3WxvI5G0Y5uIeYVphE9YY+OJA6fS
         pqvjHuEIAVqCJflcIj0rmeNclipdpZRw7a/IkaGTAhU8+v+KkEzCR0eCIAfTcvQDlVWL
         ENCw==
X-Gm-Message-State: AB4q+uErxtHsmzACfs9CAzqdSh4vv5n8m6cv8aOhJT3NoJtqDsPSvQTm
	ZWLgcTeNke4RETG0kafCZCpT188N+WTX+rikHt/tr8rq8DtvjZW6Z7EiU84og1oQXI4HrGM3esi
	KRNStcb0P3isyslsNwFo31pWMXGt7FuEIQqGbTJXZJ9nRCO9vL9j5/n6qKco7cdb3iOlrww==
X-Gm-Gg: AZFdTZfdrAxy3jPtqYdLNUcyEjsjMUmho2Osq3Jb/nX6q0lPMCjD7kQlKcUuUTMaVb2
	RiTezEZpHTZReyNxfQEfh271G7BW1OeRiyilvla7CCuJlcDm8YT/eEB0IcchG482xfmrrF8QO94
	2vMmwy5llQhJl9XTKntRsgihOM5kNsr32oth0T+l1440bpMnvv5Z8v8lb3aRYHpnZ7UmFhLkA0o
	TiKrRGWYpGtL4hxFYkTq2ENltqmyVxYefcgp+5F+bJ+GXDdM7lNvFz7iZJdAbcCDpo09AkXsKOM
	8q8UnfKnlWRxRJIfv0xAiFXBYPI0PO5HnaRnCXrVjKNtua8sLECZHLf6CwQ887mJNQbPWshglR7
	rfzDm94ngRmj+P6RwOlQP3I3/VKthzOftm4UNyy5Mu756toyKxXOskIjPr4/NIG2qia+iLws5/H
	7fW5uLP5k=
X-Received: by 2002:a05:6102:14aa:b0:7d2:ed1c:da62 with SMTP id ada2fe7eead31-7db5ba3bc65mr123969137.28.1796841338125;
        Wed, 09 Dec 2026 10:35:38 -0800 (PST)
X-Received: by 2002:a05:6102:14aa:b0:7d2:ed1c:da62 with SMTP id ada2fe7eead31-7db5ba3bc65mr123959137.28.1796841337589;
        Wed, 09 Dec 2026 10:35:37 -0800 (PST)
Received: from QCOM-LDTZRie9bq.na.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm6343481f8f.19.2026.12.09.10.35.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:36 -0800 (PST)
Date: Wed, 9 Dec 2026 19:35:35 +0100
From: Peter Hilber <peter.hilber@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: virtio-comment@lists.linux.dev, Cornelia Huck <cohuck@redhat.com>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
        Parav Pandit <parav@nvidia.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Matti Moell <matti.moell@oss.qualcomm.com>,
        Jan Kiszka <jan.kiszka@siemens.com>,
        Stefan Hajnoczi <stefanha@redhat.com>,
        Trilok Soni <trilok.soni@oss.qualcomm.com>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] Add vendor-specific device
Message-ID: <axmD1uI882pcIQFJ@QCOM-LDTZRie9bq.na.qualcomm.com>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209094445-mutt-send-email-mst@kernel.org>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209094445-mutt-send-email-mst@kernel.org>
X-Proofpoint-GUID: 1cJ6HVsoWnhOPAmCqWaqngPe_a_UI1lq
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b199f7a cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=DvW2hwdIXmb2dggoLI0A:9
 a=CjuIK1q_8ugA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX+ERL1AeZQYoK
 5wWwycjCP8Z7tDYeGtf4/Aua6LiKmQJJto3XnWBM8H1Kk+WJ8FWpEvILs0zOfJ5E9zIB40x2XvE
 yk9Dlf971WGzSnTftXKn9UGlHseKi64=
X-Proofpoint-ORIG-GUID: 1cJ6HVsoWnhOPAmCqWaqngPe_a_UI1lq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX1nXOhkMARzAQ
 +cJgQBGFE0dYCMr5VseupCcsX54KyJ6pLY1nEIJeepOua5qgKSYAEPGo37ctaCXjadDlsoZf/TN
 OOv6bD8TMrkUG8YLzBAICF6QhzBN2JxPVH86DlUF19JS0CgnlFPam89eyJG68mlOeHnldJZ0w0W
 E5W8qyZkiiG+tYsaxxKTUHTmOBZd4MvmxNP3RRi4qh4zzy3mhn8VnTDFA8LFhwhG5FP0+VzZFzu
 uvBKkMrlRYGrlfzMkx+iTLoK/t055yObsYwxewaOPlp0MO6N/G0cH9xVFDmVXCL/F15jM8/ocwe
 8jFtpfOE3P4mMRFgFLpya4cG0GPBSfFpqogQ0WMZCAbqzg490bCyyy6Rj503jc3JqaTBkGE4Su4
 PjJHeh12qHtU4XQOITTM/KBmOmzIVq9g0WcN5WXYo4VVUI676Xa8Xxfl7Alxo2G+HNuMIInaVLQ
 /7oD/EVcqIDAScI1fOA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090070

On Wed, Dec 09, 2026 at 09:45:36AM -0500, Michael S. Tsirkin wrote:
> On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
> > This series reserves device ID 52 for vendor-specific devices and adds a
> > minimal device specification for them, as suggested in the discussion
> > of the QPSFI device ID [1][2][3][4]. The series supersedes the QPSFI
> > patch [1].
> > 
> > The Linux DCP display driver series [5], to be updated, is planned as
> > the first user. That driver is intended to be upstreamed.
> > 
> > As the device ID alone does not identify the interface of a
> > vendor-specific device, a driver is not selected based on the device ID
> > alone. Instead, a normative statement requires that the driver identify
> > the device by platform-specific means before setting the FEATURES_OK
> > status bit.
> 
> 
> There was a suggestion to use 0, can you pls include a short discussion
> of why is 52 preferred?
> 

I will do so. Device ID 0 is not used because

- the device ID table designates device ID 0 as "reserved (invalid)",

- the MMIO transport uses device ID 0 for placeholder devices, which the
  driver must ignore.

> > Requiring the identification only before FEATURES_OK allows for generic
> > code, such as the Linux virtio core, which currently resets the device
> > and sets the ACKNOWLEDGE status bit before matching a driver. Unlike in
> > [4], the normative statement addresses the driver rather than the
> > platform, as the platform is not a conformance target.
> 
> So why not DRIVER? Seems more logical.
> 

I would prefer FEATURES_OK, which would give more flexibility to the
driver. After setting DRIVER, the driver can read the configuration
space. This would make it easier to distinguish vendor-specific devices
from the same vendor using in-band information.

Drivers of other vendors can be kept away from the device by
platform-specific means, such as matching on the transport vendor ID.

FEATURES_OK would also be consistent with the driver initialization
requirements, which allow the driver, after setting the DRIVER bit, to

	read (but MUST NOT write) the device-specific configuration
	fields to check that it can support the device before accepting
	it

and to set the FAILED status bit otherwise.

Thanks for the comments,

Peter

> > This series does not define an in-band identification of
> > vendor-specific devices. Such an identification, e.g. a UUID in the
> > device configuration space, could be added later through a feature bit.
> > 
> > [1] https://lore.kernel.org/virtio-comment/20261021180031.7175-1-peter.hilber@oss.qualcomm.com/
> > [2] https://lore.kernel.org/virtio-comment/d4a11a65-ebed-41c9-8482-cf0ec94dce79@gmail.com/
> > [3] https://lore.kernel.org/virtio-comment/CAAjaMXZgKGWL0dJJSh74Pf20EezY8zPOsSg1aNkp_ssvXuP7BQ@mail.gmail.com/
> > [4] https://lore.kernel.org/virtio-comment/20261022091645-mutt-send-email-mst@kernel.org/
> > [5] https://lore.kernel.org/all/20261126-jshekhar-v3-dcp-v3-0-f1e9d7505039@oss.qualcomm.com/
> > 
> > Peter Hilber (2):
> >   content: Reserve ID 52 for vendor-specific devices
> >   virtio-vendor: Add device specification
> > 
> >  conformance.tex                            | 12 ++++++++----
> >  content.tex                                |  3 +++
> >  device-types/vendor/description.tex        | 21 +++++++++++++++++++++
> >  device-types/vendor/device-conformance.tex |  4 ++++
> >  device-types/vendor/driver-conformance.tex |  7 +++++++
> >  5 files changed, 43 insertions(+), 4 deletions(-)
> >  create mode 100644 device-types/vendor/description.tex
> >  create mode 100644 device-types/vendor/device-conformance.tex
> >  create mode 100644 device-types/vendor/driver-conformance.tex
> > 
> > -- 
> > 2.53.0
> > 
> 
