Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721153;
	b=n9QuHnc3ta/V/rdmJEvuzVmy4N8SfNH77vgzoavb8wpPA8vGEAmEZeEw/Uk7GltJ8tAm
	 4ig51LAuYkLtPAi4ug4Cfr+UxyRXcxW9IXHgzaN5rQ2hEq/BRfQfz4VJDhrXTWi0olUkv
	 ZcM5qzJoFMJ+jjHRPE3P7zO/Zrn/8QTGlacbvCUsgW29F6C4TC5OHxTiebsN/LRlWldvI
	 lCONaK/fGVtxYMrvSZrga/oa7Q2GeJKSqh7UNppSAsYiM/e8NE8s9WaTiVkC7uDS0OCJY
	 liX3KM//Nfudf7NopEG2cUVag9HMvEf7M5QSNRC6q1n2UshB4fvT4tBZcGqiA+dwVLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721153;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:User-Agent:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=hORgT+HK3vL6eXt3CjGtcD/49utCUygl3PJ+UKuMwIE=;
	b=n+GSAmQ0qNgKGjw6AVFNqonM2zsWihOjzFiqBogZoZ3YUZu7tu8ysGFrhnasLTiAIKkF
	 j3Twkti6BvA68WoyCjIQO4jk0lEV/j5LsPuhae1SWIjT5SEpWND+WtqncL7bQ1tRN5aTc
	 ZKMAXxRmaCepCP958BWHu813+JLD0YT8Gmr8L+q+EVX7uTDx0a5M5lsyUeXIVzK/WD6wo
	 EPZflurPBJ6Zrxm/b68JT+ZvZK+0rv1Iz0mqOOJWiHzFBrPFVSkWpbIc+Q3rblVdWE1sd
	 kNBfFs9p8X0lh9Oh4kxdezja4RSenHSZQ/5+EhgPSkAjR7koB8O8whK5NzZ+60ZsFUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SXMJLPmW;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C05606A31D
	for <virtio-comment@lists.linux.dev>; Tue,  8 Dec 2026 09:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SXMJLPmW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796721151;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hORgT+HK3vL6eXt3CjGtcD/49utCUygl3PJ+UKuMwIE=;
	b=SXMJLPmWg/CnmomUaq7Q9rOzbmdtHGrDJoLH7etkXLRp1WfbVhThwblzOYjPdXCENoyn8D
	YPBgD8XPO1IpHPUN9te1N+PD6ZUBZC4yCA9nGVDS/4yNql0nePoHKsliaMXxnDggF5r1wV
	SvU6PzBM9/+Qjzgm0Xxymi8MWEK1UiI=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-86-dfxNkkucOYWNIKUXd9S-9Q-1; Tue,
 8 Dec 2026 09:12:28 +0000
X-MC-Unique: dfxNkkucOYWNIKUXd9S-9Q-1
X-Mimecast-MFC-AGG-ID: dfxNkkucOYWNIKUXd9S-9Q_1796721148
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 0A91818E68CA
	for <virtio-comment@lists.linux.dev>; Tue,  8 Dec 2026 09:12:28 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id CB64930003A9;
	Tue,  8 Dec 2026 09:12:26 +0000 (UTC)
Date: Tue, 8 Dec 2026 09:12:25 +0000
From: "Richard W.M. Jones" <rjones@redhat.com>
To: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Kevin Wolf <kwolf@redhat.com>, virtio-comment@lists.linux.dev,
	mst@redhat.com, cohuck@redhat.com
Subject: Re: [PATCH 1/1] virtio-blk: Support extended device identifiers
Message-ID: <20261208091225.GI1433@redhat.com>
References: <20261204093804.16684-1-kwolf@redhat.com>
 <20261204093804.16684-2-kwolf@redhat.com>
 <20261207205151.GA90549@shajnocz.csb>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261207205151.GA90549@shajnocz.csb>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: wBls_hyx5W27tsikS7ULRZlgyyLYr30SI9yydHeynB0_1796721148
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 07, 2026 at 03:51:51PM -0500, Stefan Hajnoczi wrote:
> On Fri, Dec 04, 2026 at 10:38:04AM +0100, Kevin Wolf wrote:
> > So far, VIRTIO_BLK_T_GET_ID requests returned arbitrary ASCII strings
> > that were limited to 20 bytes and had no particular meaning attached.
> > Both of these properties are too limiting for some use cases.
> > 
> > While in theory, 20 ASCII bytes are enough to distinguish all devices of
> > a single machine, in practice users want descriptive names and sometimes
> > can't even freely choose the identifier. A common case is conversion of
> > an existing VM from a different device type while keeping the existing
> > (potentially longer) identifier so that the OS can stilll recognise the
> > disk with an identifier it stored before the conversion (e.g. think of
> > /dev/disk/by-id/ paths).
> 
> The use case of being able to pass in an external identifier that is
> longer than 20 bytes is valid, but I'm dubious of the idea that the
> guest OS will still be able to recognize the device after switching to
> virtio-blk.
> 
> The SCSI, NVMe, and virtio-blk udev rules produce different symlinks.
> Supporting longer serial strings does not eliminate the need to modify
> the guest (e.g. custom udev rules to create symlinks that look like
> SCSI).

For a VMware (pvscsi) -> virtio-blk conversion specifically, the idea
is that virt-v2v would add a new udev rule for this.  But I agree in
general with the point.

For other MTV cases it seems as if the requirement is around making
sure there is some unique, permanent identifier that follows each disk
from VMware into Kubevirt YAML files and which tooling both inside and
outside the final guest can access.  Some (custom?) software requires
this for tracking disks, the exact software and what it's trying to do
are still a bit unclear to me.

I have asked other solutions architects from RH to comment on this.

Rich.

> > 
> > A different use case involves identifying the disk with a WWID, which
> > should be separate from the serial and have a defined structure and
> > meaning.
> > 
> > This adds a flag VIRTIO_BLK_F_EXT_GET_ID to enable an extended form of
> > the request type that supports multiple different identifier types and
> > identifier lengths up to 255 bytes.
> > 
> > There are two noteworthy compatibility considerations:
> > 
> > - There are concerns that applications might exist that cannot handle an
> >   extension of the existing identifier (now called serial in agreement
> >   with the implementations in Linux and QEMU) to more than 20 bytes.
> >   While no such applications are known and it is generally expected that
> >   new VMs can make use of longer strings without any problems, an
> >   alternative device identifcation string is introduced so that a short
> >   serial can be kept while still making a longer string available to the
> >   driver.
> 
> Sounds good. It might be worth mentioning that code searches on GitHub
> showed that scripts and application access the virtio-blk "serial" sysfs
> property directly - these are the users who are at risk of breakage if
> the serial string changes size. The sysfs attr isn't documented as
> stable, so in theory no one should rely on it, but in practice it seems
> software does (and it's possible that some applications read into a
> hardcoded 20-byte buffer).
> 
> > 
> > - QEMU has an implementation bug that makes it accept a configuration
> >   with serials longer than 20 bytes, but truncates it to 20 bytes in
> >   VIRTIO_BLK_T_GET_ID. This has no impact on the device behaviour
> >   specified in this change, but drivers may want to facilitate upgrades
> >   from truncated serials to their full version by exposing the device
> >   both with the full serial and a version truncated to 20 bytes (e.g.
> >   for symlinks created in udev rules).
> > 
> > Signed-off-by: Kevin Wolf <kwolf@redhat.com>
> > ---
> >  device-types/blk/description.tex | 80 ++++++++++++++++++++++++++++++--
> >  1 file changed, 75 insertions(+), 5 deletions(-)
> > 
> > diff --git a/device-types/blk/description.tex b/device-types/blk/description.tex
> > index 3b3a4e7..e8408c0 100644
> > --- a/device-types/blk/description.tex
> > +++ b/device-types/blk/description.tex
> > @@ -73,6 +73,10 @@ \subsection{Feature bits}\label{sec:Device Types / Block Device / Feature bits}
> >      VIRTIO_BLK_REQ_FLAG_OUT_FUA flag in the \field{flags} bitfield of the
> >      \field{virtio_blk_req} structure for VIRTIO_BLK_T_OUT requests.
> >  
> > +\item[VIRTIO_BLK_F_EXT_GET_ID (20)] Device supports the extended version of the
> > +    VIRTIO_BLK_T_GET_ID request type, which enables multiple identifier types
> > +    and longer values.
> > +
> >  \end{description}
> >  
> >  \subsubsection{Legacy Interface: Feature bits}\label{sec:Device Types / Block Device / Feature bits / Legacy Interface: Feature bits}
> > @@ -122,7 +126,9 @@ \subsection{Device configuration layout}\label{sec:Device Types / Block Device /
> >          le32 max_write_zeroes_sectors;
> >          le32 max_write_zeroes_seg;
> >          u8 write_zeroes_may_unmap;
> > -        u8 unused1[3];
> > +        u8 serial_len;
> > +        u8 device_id_len;
> > +        u8 scsi_name_len;
> 
> Are these necessary? The driver can tell how long the string is either
> by searching for the NUL terminator or by looking at struct
> vring_used_elem's len field.
> 
> >          le32 max_secure_erase_sectors;
> >          le32 max_secure_erase_seg;
> >          le32 secure_erase_sector_alignment;
> > @@ -222,6 +228,19 @@ \subsection{Device configuration layout}\label{sec:Device Types / Block Device /
> >  terminated by the device with a "zone resources exceeded" error as defined for
> >  specific commands later.
> >  
> > +If the device offers VIRTIO_BLK_F_EXT_GET_ID, the following fields are valid
> > +and contain the length of an identification string in bytes, not including any
> > +trailing NUL characters. A value of 0 means that the respective identifier is
> > +not provided by the device. The fields can be read before the driver accepts
> > +the feature.
> > +
> > +\begin{itemize}
> > +\item \field{serial_len} is the length of the serial string (in previous
> > +    versions of the standard the single device ID string).
> > +\item \field{device_id_len} is the length of the secondary device ID string.
> > +\item \field{scsi_name_len} is the length of the SCSI name string.
> > +\end{itemize}
> > +
> >  \subsubsection{Legacy Interface: Device configuration layout}\label{sec:Device Types / Block Device / Device configuration layout / Legacy Interface: Device configuration layout}
> >  When using the legacy interface, transitional devices and drivers
> >  MUST format the fields in struct virtio_blk_config
> > @@ -515,9 +534,45 @@ \subsection{Device Operation}\label{sec:Device Types / Block Device / Device Ope
> >  the device to discard the specified range, provided that following reads return
> >  zeroes.
> >  
> > -VIRTIO_BLK_T_GET_ID requests fetch the device ID string from the device into
> > -\field{data}.  The device ID string is a NUL-padded ASCII string up to 20 bytes
> > -long.  If the string is 20 bytes long then there is no NUL terminator.
> > +VIRTIO_BLK_T_GET_ID requests fetch a device ID string from the device into
> > +\field{data}.
> > +
> > +If the VIRTIO_BLK_F_EXT_GET_ID feature is negotiated, \field{sector} selects
> > +the device identifier type from of the following types:
> > +
> > +\begin{lstlisting}
> > +#define VIRTIO_BLK_ID_SERIAL    0
> > +#define VIRTIO_BLK_ID_DEVICE_ID 1
> > +#define VIRTIO_BLK_ID_SCSI_NAME 2
> > +\end{lstlisting}
> > +
> > +The device identifier types are defined as follows:
> > +\begin{itemize}
> > +\item[VIRTIO_BLK_ID_SERIAL] is an arbitrary NUL-terminated ASCII string (in
> > +    previous versions of the standard the single device ID string) serving as
> > +    the serial string.
> > +\item[VIRTIO_BLK_ID_DEVICE_ID] is also an arbitrary NUL-terminated ASCII string
> > +    and serves as an alternative device identifier primarily for cases where
> > +    the serial string cannot be extended beyond the traditional 20 bytes limit
> > +    for compatibility reasons, but a longer identification string is still
> > +    needed.
> > +\item[VIRTIO_BLK_ID_SCSI_NAME] is a NUL-terminated UTF-8 string to be
> > +    interpreted as a SCSI name string as defined by the SCSI Primary Commands
> > +    specification for VPD page 83h, designator type 8h.
> > +\end{itemize}
> > +
> > +The length field in the device configuration structure is of type u8 for all
> > +device identifier types, which limits their length to 255 bytes plus the
> > +terminating NUL byte.
> > +
> > +If \field{data} is longer than the requested device identifier including the
> > +terminating NUL byte, the device will put the device identifier at the start of
> > +\field{data} and the value of the remaining bytes in \field{data} is undefined.
> > +
> > +If the VIRTIO_BLK_F_EXT_GET_ID feature is not negotiated, the request always
> > +fetches the serial string, which is then a NUL-padded (not only NUL-terminated)
> > +ASCII string up to 20 bytes long. If the string is 20 bytes long, then there
> > +is no NUL terminator.
> >  
> >  The \field{data} used for VIRTIO_BLK_T_GET_LIFETIME requests is populated
> >  by the device, and is of the form
> > @@ -911,7 +966,11 @@ \subsection{Device Operation}\label{sec:Device Types / Block Device / Device Ope
> >  virtio_blk_discard_write_zeroes for VIRTIO_BLK_T_DISCARD,
> >  VIRTIO_BLK_T_SECURE_ERASE and VIRTIO_BLK_T_WRITE_ZEROES requests.
> >  
> > -The length of \field{data} MUST be 20 bytes for VIRTIO_BLK_T_GET_ID requests.
> > +If VIRTIO_BLK_F_EXT_GET_ID is not negotiated, the length of \field{data} MUST
> > +be 20 bytes for VIRTIO_BLK_T_GET_ID requests and \field{sector} SHOULD be 0.
> > +
> > +If VIRTIO_BLK_F_EXT_GET_ID is negotiated, \field{sector} MUST be a valid device
> > +identifier type.
> >  
> >  VIRTIO_BLK_T_DISCARD requests MUST NOT contain more than
> >  \field{max_discard_seg} struct virtio_blk_discard_write_zeroes segments in
> > @@ -1070,6 +1129,17 @@ \subsection{Device Operation}\label{sec:Device Types / Block Device / Device Ope
> >    for implementations that do not wish to be safe against such data losses.
> >  \end{note}
> >  
> > +If in a VIRTIO_BLK_T_GET_ID request, \field{data} is too short to keep the full
> > +device identifier, the device SHOULD set \field{status} to VIRTIO_BLK_S_IOERR
> > +and SHOULD NOT write to \field{data}. If VIRTIO_BLK_F_EXT_GET_ID was not
> > +negotiated, but the serial string of the device is longer than 20 bytes, this
> > +is always the case.
> > +
> > +If VIRTIO_BLK_F_EXT_GET_ID was negotiated and \field{sector} does not contain a
> > +valid device identifier type or the specified device identifier type is not
> > +available on the device, the device MUST set \field{status} to
> > +VIRTIO_BLK_S_UNSUPP and MUST NOT write to \field{data}.
> > +
> >  If the device is backed by storage providing lifetime metrics (such as eMMC
> >  or UFS persistent storage), the device SHOULD offer the VIRTIO_BLK_F_LIFETIME
> >  flag. The flag MUST NOT be offered if the device is backed by storage for which
> > -- 
> > 2.56.1
> > 

-- 
Richard Jones, Virtualization Group, Red Hat http://people.redhat.com/~rjones
Read my programming and virtualization blog: http://rwmj.wordpress.com
virt-top is 'top' for virtual machines.  Tiny program with many
powerful monitoring features, net stats, disk stats, logging, etc.
http://people.redhat.com/~rjones/virt-top

