Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796380635;
	b=lHPIwQ120dZ/GlLGYKtZDQaLoG98qtvRfp+5mqQeBi3oirS9fWtFXhebBSq70X3IQQlM
	 hAS/L0mfy0ScziqinHO9mWwUPGKgR3zdWMMj9WAX7nYO1Ny12FiUgt0xlMIfxU95pb5G1
	 HR6wO9sEdGFr6e4PRRN6corvpSJrvZePdndDmwK+ZlgtSStNW+PLAhQq+yJ9OCV3PyJI6
	 4a+HGZdjxnytZfFzie7nTGEeC51tLOKjfV7z+Yp3JLbnwhn1x8nkXzG2Ik+o9oijvD4PR
	 Xi+05hW4TP3ef/r0YO+e/MENN8NLhKkrhGoegTqeDGvNFuqGb2gWuMLwOhJCBeS3nNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MMtpsh/umatGXYR8fTGIMBDP94OJWVgXiicckffZa54=;
	b=qylU3OHF9BLFV3MRHtIsn/VPOIDOgylUmfon+SNUqc1JnGBxihbwCP1hzEVvP0e4qwI4
	 3Hq16R53ys7ZqXY7FYQLKsMKeXkfzQMkHzUeBcEmDfh0UTGOreAxy0urMe1EiJCHSvkIa
	 iP/gU4/mVNW37ELD/HzL+aK1j2s13C2Clu0dVqCGAgEPC2yU3xmjWVdbDQcOwE9IN2Vm4
	 dQvkKFG5ByeWOt8ZLsoQwICZX+YG5vzbCxRtAmpLzQgGGDB8FHW2EHoK/tb2K1JZZ0kFs
	 ZvBDk5B92FTvdtiau+E5JUNVubiGqA7MlgFk6OHy7KQ6CnPkAiNLS0q20tdjKZ+b3Xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wOMtS0KT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5F5606A332
	for <virtio-comment@lists.linux.dev>; Fri,  4 Dec 2026 10:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA5F5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wOMtS0KT
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso6408795e9.1
        for <virtio-comment@lists.linux.dev>; Fri, 04 Dec 2026 02:37:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796380633; cv=none;
        d=google.com; s=arc-20260327;
        b=d07op+2/BzrGHX3X9+BaA7iieQNRoAL6c9GDHnPDyXJt6IW5mhp1kRMRMPF2PMIu4j
         58wCJc42YcKPzZjf4kD2Qo/c7aOgV/4jPEdzW5qIuFVwvc/Mb02cJbrJXNYwMZJar6rO
         eCGLP5R/iMe4Mjw99F9vRe+DGLgOL47f8Yc8KNTKEM58sbVFsDV4LnRbTCIF+pAtmdbn
         FSfzg66K7cHpT7RbfnQ4dInGiOqB/dqMAz8FQXz5t4G9lThydT6pfD1VSUUn0dVcZxK0
         Xpj7459DwjVdIaMJ9ycTohorc6f91rpwVr40ucUf9l1NBWdUSweEB0U+0SMNSg+xDg3h
         h7RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MMtpsh/umatGXYR8fTGIMBDP94OJWVgXiicckffZa54=;
        fh=4uZ28kzJ0oboToaryccmvBeM3BeZ39qYVnfYRgXLvWI=;
        b=IhUAgD86zjx9p/1pZs/2WHs7XyHmMZ4HnuKaUaqW6sKLBfzXrWN+RZ5fz2zj3PKTlA
         PBUGKVYdQq2N7qf2NglyJyBbvbQoEfKz4HpNuwGpxs9/Mekj8C4Z3EB10Rwv29pHuU6+
         si/mRTdtUWHCf+TaBv7L0sbJTzwSBQzlJIO72hFh429Zcm/sS+9mVGtizsgWhru36wl6
         BiYavnGu/Hug7MwZZLZCPcC7BxpGvVatjARgyhF50ji4a1Xoe5Ci5MB/DbUm1hnT1E8e
         gf/1pey85xvNuh3jXY+OIXYm1lZP0f9FGQQmpX/KA852cE6BDlptIY9b5ApPb0ZsQZxa
         GSew==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796380633; x=1796985433; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MMtpsh/umatGXYR8fTGIMBDP94OJWVgXiicckffZa54=;
        b=wOMtS0KTSnGDzG4SFRyJLfmksRLpl8ScMrlaWZR2jYWEOcf3QqqXWMUyPpoQ+rUn64
         Pv6eeGgGD8mwzX5ZDjvB31qGhaKdcmD51vooBAIB597uxZvQwsfvAEmct/WGRVTFAmOb
         NV1IA7uHEvBgIrSweYDakS6hFf920rWM46cpCeJwBeHyIuWGPt2ZPNMecrZq6Wo6wap/
         IPsLB1V1TbBjxYC2k7yMzqqjrYUuah6/gvRpDXBohVITNV7PLVGXRtrVMVDDO+1y/Fv/
         KFLPoD/3es20N/lg7lZTdWvnMHCKmWWRpeASHq3YexwcTU0hh6x7YoKZ1/9ny2KfBS/F
         190g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380633; x=1796985433;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MMtpsh/umatGXYR8fTGIMBDP94OJWVgXiicckffZa54=;
        b=PNecwAXOQQbUCx0vxdk0sNv8oKna11fIE9x9xUIe6rUFKSXxo59NLzaB8SuZ4mpvmW
         S+HHD6jqcCUA9WpbM7eex37GsXXnOFZ48MLAJqJO1aW6a9RIEc/4DMUfaMU85SkQ2e2Y
         L5EQKOb2NCHVtddePRd1t2RCusduxfXC+m2hfbxMDHBHiukL+VIxE/RJ9s4lXkApn7q8
         V4wpLeC1PrhqmtKaYeQaQrQX+rWW/bkVaSxh7RtYrHlb49rO8vYXXAj/RZbeK7SdFoUt
         +6DU4NQXP7hKGG7CMmCjxpD26petW96gGrSFHczzawFEmOau4FX1UwLw8xpHKXRbOvxt
         nLiQ==
X-Gm-Message-State: APuU4Z9hF1C76MG0rE97e+LxIIZbYGHc4Cq6vz+wgNWP+HUCDjYheSQ0
	1dzJQZhhWaRPOR1WdQynQ3Q7gFSii1OzuHmZLhpFSznuv8DKGJWKECmsgXewPphpLc96b0Nz2gY
	PVgcIyy2zvzh1urYY7ps1gMlgnMSwLMsLscScMNcX4A==
X-Gm-Gg: AZFdTZfi7z8u+pg5XlZxAJOSNSr0xL7KI5mVEHBZxlfsjtOKKzb1Y1mZlC43NmEIfg9
	Yik7XvnfuyN0V7J7yfLKYCL2mNx849ZpV5/3hg5xkOjxutirFCzqhDK0Bz+iQ9APX0HWh0YZxry
	YOu2kOJRyUZVm5l19nBPu/341gzhlnYCFft1AejYfON/0JM99K7X23IKQdHt6VQc6HJKLuXpzZj
	gT/OjjVt8HRy5FF4r6PAd8fXFT+QWPMx+AEMrF9UIFEu0bkB7HitAUn51L5oeK3Xdu30JTmuIHy
	+PKm5ha2QM2hgbFqcdZjgsOC4DwqH0dhQFLbo8O6a/6su6rSBQK+B5zcfljzjEhVQBpdWo2OtE+
	gbWvQL9tK7gcGQodb10Xchev/d9QEmif4+9VNYKTtzx8rBEcgEhE/a5sZrzsT4Ruhld0eJ+8ps7
	LCIMqRub/2TJ4/SlY3MQ/iIMKFvfCJ4Aw6MXgClhgmjOiLQu21nDOLZkuv+iM2ctIW6XZGiWdDT
	4yWFQts05Aon8nsyFKV6A==
X-Received: by 2002:a05:600c:4712:b0:4a2:1a:a120 with SMTP id
 5b1f17b1804b1-4bbeb8bd512mr29412505e9.6.1796380633237; Fri, 04 Dec 2026
 02:37:13 -0800 (PST)
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204093804.16684-1-kwolf@redhat.com> <20261204093804.16684-2-kwolf@redhat.com>
In-Reply-To: <20261204093804.16684-2-kwolf@redhat.com>
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Date: Fri, 4 Dec 2026 12:36:47 +0200
X-Gm-Features: Aa3M54pZ-VcJisBDj_VkYy5JCbQH_gNrpDjCfojWMHZrpLNBQGHjEl4pkroA7E4
Message-ID: <CAAjaMXa3reOG0g_UbwgCkTsS5ZrvQO3JhJ01=zJJ5bv4xunOqw@mail.gmail.com>
Subject: Re: [PATCH 1/1] virtio-blk: Support extended device identifiers
To: Kevin Wolf <kwolf@redhat.com>
Cc: virtio-comment@lists.linux.dev, rjones@redhat.com, stefanha@redhat.com, 
	mst@redhat.com, cohuck@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 11:38=E2=80=AFAM Kevin Wolf <kwolf@redhat.com> wrote=
:
>
> So far, VIRTIO_BLK_T_GET_ID requests returned arbitrary ASCII strings
> that were limited to 20 bytes and had no particular meaning attached.
> Both of these properties are too limiting for some use cases.
>
> While in theory, 20 ASCII bytes are enough to distinguish all devices of
> a single machine, in practice users want descriptive names and sometimes
> can't even freely choose the identifier. A common case is conversion of
> an existing VM from a different device type while keeping the existing
> (potentially longer) identifier so that the OS can stilll recognise the
> disk with an identifier it stored before the conversion (e.g. think of
> /dev/disk/by-id/ paths).
>
> A different use case involves identifying the disk with a WWID, which
> should be separate from the serial and have a defined structure and
> meaning.
>
> This adds a flag VIRTIO_BLK_F_EXT_GET_ID to enable an extended form of
> the request type that supports multiple different identifier types and
> identifier lengths up to 255 bytes.
>
> There are two noteworthy compatibility considerations:
>
> - There are concerns that applications might exist that cannot handle an
>   extension of the existing identifier (now called serial in agreement
>   with the implementations in Linux and QEMU) to more than 20 bytes.
>   While no such applications are known and it is generally expected that
>   new VMs can make use of longer strings without any problems, an
>   alternative device identifcation string is introduced so that a short
>   serial can be kept while still making a longer string available to the
>   driver.
>
> - QEMU has an implementation bug that makes it accept a configuration
>   with serials longer than 20 bytes, but truncates it to 20 bytes in
>   VIRTIO_BLK_T_GET_ID. This has no impact on the device behaviour
>   specified in this change, but drivers may want to facilitate upgrades
>   from truncated serials to their full version by exposing the device
>   both with the full serial and a version truncated to 20 bytes (e.g.
>   for symlinks created in udev rules).
>
> Signed-off-by: Kevin Wolf <kwolf@redhat.com>
> ---
>  device-types/blk/description.tex | 80 ++++++++++++++++++++++++++++++--
>  1 file changed, 75 insertions(+), 5 deletions(-)
>
> diff --git a/device-types/blk/description.tex b/device-types/blk/descript=
ion.tex
> index 3b3a4e7..e8408c0 100644
> --- a/device-types/blk/description.tex
> +++ b/device-types/blk/description.tex
> @@ -73,6 +73,10 @@ \subsection{Feature bits}\label{sec:Device Types / Blo=
ck Device / Feature bits}
>      VIRTIO_BLK_REQ_FLAG_OUT_FUA flag in the \field{flags} bitfield of th=
e
>      \field{virtio_blk_req} structure for VIRTIO_BLK_T_OUT requests.
>
> +\item[VIRTIO_BLK_F_EXT_GET_ID (20)] Device supports the extended version=
 of the
> +    VIRTIO_BLK_T_GET_ID request type, which enables multiple identifier =
types
> +    and longer values.
> +
>  \end{description}
>
>  \subsubsection{Legacy Interface: Feature bits}\label{sec:Device Types / =
Block Device / Feature bits / Legacy Interface: Feature bits}
> @@ -122,7 +126,9 @@ \subsection{Device configuration layout}\label{sec:De=
vice Types / Block Device /
>          le32 max_write_zeroes_sectors;
>          le32 max_write_zeroes_seg;
>          u8 write_zeroes_may_unmap;
> -        u8 unused1[3];
> +        u8 serial_len;
> +        u8 device_id_len;
> +        u8 scsi_name_len;
>          le32 max_secure_erase_sectors;
>          le32 max_secure_erase_seg;
>          le32 secure_erase_sector_alignment;
> @@ -222,6 +228,19 @@ \subsection{Device configuration layout}\label{sec:D=
evice Types / Block Device /
>  terminated by the device with a "zone resources exceeded" error as defin=
ed for
>  specific commands later.
>
> +If the device offers VIRTIO_BLK_F_EXT_GET_ID, the following fields are v=
alid
> +and contain the length of an identification string in bytes, not includi=
ng any
> +trailing NUL characters. A value of 0 means that the respective identifi=
er is
> +not provided by the device. The fields can be read before the driver acc=
epts
> +the feature.
> +
> +\begin{itemize}
> +\item \field{serial_len} is the length of the serial string (in previous
> +    versions of the standard the single device ID string).
> +\item \field{device_id_len} is the length of the secondary device ID str=
ing.
> +\item \field{scsi_name_len} is the length of the SCSI name string.
> +\end{itemize}
> +
>  \subsubsection{Legacy Interface: Device configuration layout}\label{sec:=
Device Types / Block Device / Device configuration layout / Legacy Interfac=
e: Device configuration layout}
>  When using the legacy interface, transitional devices and drivers
>  MUST format the fields in struct virtio_blk_config
> @@ -515,9 +534,45 @@ \subsection{Device Operation}\label{sec:Device Types=
 / Block Device / Device Ope
>  the device to discard the specified range, provided that following reads=
 return
>  zeroes.
>
> -VIRTIO_BLK_T_GET_ID requests fetch the device ID string from the device =
into
> -\field{data}.  The device ID string is a NUL-padded ASCII string up to 2=
0 bytes
> -long.  If the string is 20 bytes long then there is no NUL terminator.
> +VIRTIO_BLK_T_GET_ID requests fetch a device ID string from the device in=
to
> +\field{data}.
> +
> +If the VIRTIO_BLK_F_EXT_GET_ID feature is negotiated, \field{sector} sel=
ects
> +the device identifier type from of the following types:
> +
> +\begin{lstlisting}
> +#define VIRTIO_BLK_ID_SERIAL    0
> +#define VIRTIO_BLK_ID_DEVICE_ID 1
> +#define VIRTIO_BLK_ID_SCSI_NAME 2
> +\end{lstlisting}
> +
> +The device identifier types are defined as follows:
> +\begin{itemize}
> +\item[VIRTIO_BLK_ID_SERIAL] is an arbitrary NUL-terminated ASCII string =
(in
> +    previous versions of the standard the single device ID string) servi=
ng as
> +    the serial string.
> +\item[VIRTIO_BLK_ID_DEVICE_ID] is also an arbitrary NUL-terminated ASCII=
 string
> +    and serves as an alternative device identifier primarily for cases w=
here
> +    the serial string cannot be extended beyond the traditional 20 bytes=
 limit
> +    for compatibility reasons, but a longer identification string is sti=
ll
> +    needed.
> +\item[VIRTIO_BLK_ID_SCSI_NAME] is a NUL-terminated UTF-8 string to be
> +    interpreted as a SCSI name string as defined by the SCSI Primary Com=
mands
> +    specification for VPD page 83h, designator type 8h.
> +\end{itemize}
> +
> +The length field in the device configuration structure is of type u8 for=
 all

nit:

s/The length field/The \field{length} field

> +device identifier types, which limits their length to 255 bytes plus the
> +terminating NUL byte.
> +
> +If \field{data} is longer than the requested device identifier including=
 the
> +terminating NUL byte, the device will put the device identifier at the s=
tart of
> +\field{data} and the value of the remaining bytes in \field{data} is und=
efined.
> +
> +If the VIRTIO_BLK_F_EXT_GET_ID feature is not negotiated, the request al=
ways
> +fetches the serial string, which is then a NUL-padded (not only NUL-term=
inated)
> +ASCII string up to 20 bytes long. If the string is 20 bytes long, then t=
here
> +is no NUL terminator.
>
>  The \field{data} used for VIRTIO_BLK_T_GET_LIFETIME requests is populate=
d
>  by the device, and is of the form
> @@ -911,7 +966,11 @@ \subsection{Device Operation}\label{sec:Device Types=
 / Block Device / Device Ope
>  virtio_blk_discard_write_zeroes for VIRTIO_BLK_T_DISCARD,
>  VIRTIO_BLK_T_SECURE_ERASE and VIRTIO_BLK_T_WRITE_ZEROES requests.
>
> -The length of \field{data} MUST be 20 bytes for VIRTIO_BLK_T_GET_ID requ=
ests.
> +If VIRTIO_BLK_F_EXT_GET_ID is not negotiated, the length of \field{data}=
 MUST
> +be 20 bytes for VIRTIO_BLK_T_GET_ID requests and \field{sector} SHOULD b=
e 0.
> +

Missing a MUST requirement for length of \field{data} in case
VIRTIO_BLK_F_EXT_GET_ID is negotiated. It's implied earlier but should
also be a normative statement for consistency with the "no
VIRTIO_BLK_F_EXT_GET_ID" case.

> +If VIRTIO_BLK_F_EXT_GET_ID is negotiated, \field{sector} MUST be a valid=
 device
> +identifier type.
>
>  VIRTIO_BLK_T_DISCARD requests MUST NOT contain more than
>  \field{max_discard_seg} struct virtio_blk_discard_write_zeroes segments =
in
> @@ -1070,6 +1129,17 @@ \subsection{Device Operation}\label{sec:Device Typ=
es / Block Device / Device Ope
>    for implementations that do not wish to be safe against such data loss=
es.
>  \end{note}
>
> +If in a VIRTIO_BLK_T_GET_ID request, \field{data} is too short to keep t=
he full
> +device identifier, the device SHOULD set \field{status} to VIRTIO_BLK_S_=
IOERR
> +and SHOULD NOT write to \field{data}. If VIRTIO_BLK_F_EXT_GET_ID was not
> +negotiated, but the serial string of the device is longer than 20 bytes,=
 this
> +is always the case.
> +
> +If VIRTIO_BLK_F_EXT_GET_ID was negotiated and \field{sector} does not co=
ntain a
> +valid device identifier type or the specified device identifier type is =
not
> +available on the device, the device MUST set \field{status} to
> +VIRTIO_BLK_S_UNSUPP and MUST NOT write to \field{data}.
> +
>  If the device is backed by storage providing lifetime metrics (such as e=
MMC
>  or UFS persistent storage), the device SHOULD offer the VIRTIO_BLK_F_LIF=
ETIME
>  flag. The flag MUST NOT be offered if the device is backed by storage fo=
r which
> --
> 2.56.1
>
>

--=20
Manos Pitsidianakis
Emulation and Virtualization Engineer at Linaro Ltd
