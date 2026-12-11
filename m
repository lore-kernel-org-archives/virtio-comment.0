Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977513;
	b=VokYNevgosg3/+FPgzYCWK3ZVtd9sziZ1rycSy8SRtZbdlHucx+QTPD7aMSjwZEh+FeU
	 +v+hUBR+A5TPXFSPQEosOTdpnb+7DC7YQrT7IkRVVU/MQyBHFV0P2ZiHFbRWm8QcBmebi
	 AJ6tvv0qzlB6Js7G2T1mHaQ91jeSCmryhgufgvTSTqH7mOeBTzyPBKZyYOY4JRND2a/mu
	 S63zCu1JhGMNn5yMPyRQitKVnQh+3WxiB25LHgrUUVmNWm2ISYvVaDnpWVk1f9HkUe65M
	 sCy32yIR/PwCact2pe8VKeCznjSurzZNpLQOy/UqADywMSko1fkhT6WRdIJMRRgqu3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977513;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=9xRCzH2ehh9soPbdY9gjJ6w3eRNQMP9Vo4+o3Aulku0=;
	b=g+6496WRmsJv3ENEpCwqRYRlGNmYS0eGmWw/jPI+2/WC0vU5p3lCUuzko+fpJBh84jCs
	 Kc4Gy1GoPEIfdK01ugOvJ3wvBfmf3Ql6EAS3TSVqCmB8cNwAqyZ3J6VprjxlYvVjTGDLc
	 INOUGwsSuToXrpeGxA8oXhksaqEUV0EIi6X/5E90HlzqnThehGycO0IONQRRb45JEut3O
	 LkDJO4OTBSfLcPlnRr/9qeMK6e4WJ3ISPEHF6/eITlWdb5yol6KgIqFtO5ffk3ekINI5s
	 0yt9RdqnCDhUgco8Fq/0H0CH9uQQT1xAo4zSakYT/NBDdX613QLnnNu09HMZuE6QJQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZeJlHjnM;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 121B9606A31A
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 08:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 121B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZeJlHjnM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796977513;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=9xRCzH2ehh9soPbdY9gjJ6w3eRNQMP9Vo4+o3Aulku0=;
	b=ZeJlHjnMTzO6MY1YvR2FK6ExXj6oTgRHZ24HmwSx3LVQz9fHNaoz1VTCGOSiC20VPWvLLF
	SXSg27KgYvdaUuM/k0rCZdunmZnFgVeY2Pq+y3PJMDCdPjspWlMGACZC547e/QIVwDAc2H
	wl7LHV017zGdnp02zIZFdgtW+9Z9Ysg=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-314-tIyNPPf1O3uh1algzkgeAA-1; Fri,
 11 Dec 2026 08:25:08 +0000
X-MC-Unique: tIyNPPf1O3uh1algzkgeAA-1
X-Mimecast-MFC-AGG-ID: tIyNPPf1O3uh1algzkgeAA_1796977507
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8FFB41800471;
	Fri, 11 Dec 2026 08:25:07 +0000 (UTC)
Received: from desktop (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 31A7730000E7;
	Fri, 11 Dec 2026 08:25:04 +0000 (UTC)
From: Alberto Faria <afaria@redhat.com>
To: mvaralar@redhat.com,
	dverkamp@chromium.org,
	virtio-comment@lists.linux.dev,
	stefanha@redhat.com,
	mst@redhat.com
Cc: Alberto Faria <afaria@redhat.com>
Subject: [PATCH] virtio-blk: Add FUA flag for ZONE_APPEND requests
Date: Fri, 11 Dec 2026 08:25:03 +0000
Message-ID: <20261211082503.328609-1-afaria@redhat.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: SKJslyfoM9cs3wz_OzRAhdpQMi8sPdzYY78nWOa2z2c_1796977507
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Add a VIRTIO_BLK_F_REQ_FLAGS_ZONE_APPEND_FUA request flag for use with
VIRTIO_BLK_T_ZONE_APPEND requests, and a corresponding
VIRTIO_BLK_F_REQ_FLAGS_ZONE_APPEND_FUA feature bit.

This extends the existing FUA support on OUT requests to ZONE_APPEND
requests.

Signed-off-by: Alberto Faria <afaria@redhat.com>
---
 device-types/blk/description.tex | 49 +++++++++++++++++++-------------
 1 file changed, 30 insertions(+), 19 deletions(-)

diff --git a/device-types/blk/description.tex b/device-types/blk/description.tex
index 3b3a4e7..3f80ab6 100644
--- a/device-types/blk/description.tex
+++ b/device-types/blk/description.tex
@@ -67,12 +67,18 @@ \subsection{Feature bits}\label{sec:Device Types / Block Device / Feature bits}
 	from this point on in the text.
 
 \item[VIRTIO_BLK_F_REQ_FLAGS (18)] Device can interpret the \field{flags}
-    bitfield in the \field{virtio_blk_req} structure.
+    bitfield in the \field{virtio_blk_req} and \field{virtio_blk_req_za}
+    structure.
 
 \item[VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA (19)] Device supports the
     VIRTIO_BLK_REQ_FLAG_OUT_FUA flag in the \field{flags} bitfield of the
     \field{virtio_blk_req} structure for VIRTIO_BLK_T_OUT requests.
 
+\item[VIRTIO_BLK_F_REQ_FLAGS_ZONE_APPEND_FUA (20)] Device supports the
+    VIRTIO_BLK_REQ_FLAG_ZONE_APPEND_FUA flag in the \field{flags} bitfield of
+    the \field{virtio_blk_req_za} structure for VIRTIO_BLK_T_ZONE_APPEND
+    requests.
+
 \end{description}
 
 \subsubsection{Legacy Interface: Feature bits}\label{sec:Device Types / Block Device / Feature bits / Legacy Interface: Feature bits}
@@ -324,8 +330,8 @@ \subsection{Device Initialization}\label{sec:Device Types / Block Device / Devic
     driver SHOULD ignore all other fields in \field{zoned}.
 \end{itemize}
 
-The driver MUST NOT negotiate VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA without
-VIRTIO_BLK_F_REQ_FLAGS.
+The driver MUST NOT negotiate VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA or
+VIRTIO_BLK_F_REQ_FLAGS_ZONE_APPEND_FUA without VIRTIO_BLK_F_REQ_FLAGS.
 
 \devicenormative{\subsubsection}{Device Initialization}{Device Types / Block Device / Device Initialization}
 
@@ -413,7 +419,8 @@ \subsection{Device Initialization}\label{sec:Device Types / Block Device / Devic
 \end{itemize}
 
 The device MUST NOT acknowledge FEATURES_OK if the driver sets
-VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA without VIRTIO_BLK_F_REQ_FLAGS.
+VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA or VIRTIO_BLK_F_REQ_FLAGS_ZONE_APPEND_FUA without
+VIRTIO_BLK_F_REQ_FLAGS.
 
 \subsubsection{Legacy Interface: Device Initialization}\label{sec:Device Types / Block Device / Device Initialization / Legacy Interface: Device Initialization}
 
@@ -480,6 +487,8 @@ \subsection{Device Operation}\label{sec:Device Types / Block Device / Device Ope
 \begin{description}
 \item[VIRTIO_BLK_REQ_FLAG_OUT_FUA (0) for VIRTIO_BLK_T_OUT requests] Force Unit
     Access (FUA) flag.
+\item[VIRTIO_BLK_REQ_FLAG_ZONE_APPEND_FUA (0) for VIRTIO_BLK_T_ZONE_APPEND
+    requests] Force Unit Access (FUA) flag.
 \end{description}
 
 The \field{sector} number indicates the offset (multiplied by 512) where
@@ -603,7 +612,7 @@ \subsection{Device Operation}\label{sec:Device Types / Block Device / Device Ope
 \begin{lstlisting}
 struct virtio_blk_req_za {
         le32 type;
-        le32 reserved;
+        le32 flags;
         le64 sector;
         u8 data[];
         le64 append_sector;
@@ -1028,22 +1037,24 @@ \subsection{Device Operation}\label{sec:Device Types / Block Device / Device Ope
   \field{writeback} field in configuration space was 0 \textbf{all the time between
   the submission of the write and its completion};
 
-\item\label{item:flush3} the VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA feature was
-  negotiated and the VIRTIO_BLK_REQ_FLAG_OUT_FUA bit in \field{flags} was set in
-  the write request (regardless of whether the VIRTIO_BLK_F_FLUSH or
-  VIRTIO_BLK_F_CONFIG_WCE features were negotiated, and regardless of the
-  current cache mode as expressed by the value of the \field{writeback} field in
-  configuration space).
+\item\label{item:flush3} the write is a VIRTIO_BLK_T_OUT request, the
+  VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA feature was negotiated, and the
+  VIRTIO_BLK_REQ_FLAG_OUT_FUA bit in \field{flags} was set in the request;
+
+\item\label{item:flush4} the write is a VIRTIO_BLK_T_ZONE_APPEND request, the
+  VIRTIO_BLK_F_REQ_FLAGS_ZONE_APPEND_FUA feature was negotiated, and the
+  VIRTIO_BLK_REQ_FLAG_ZONE_APPEND_FUA bit in \field{flags} was set in the
+  request;
 
-\item\label{item:flush4} a VIRTIO_BLK_T_FLUSH request is sent \textbf{after the write is
+\item\label{item:flush5} a VIRTIO_BLK_T_FLUSH request is sent \textbf{after the write is
   completed} and is completed itself.
 \end{enumerate}
 
 If the device is backed by persistent storage, the device MUST ensure that
 stable writes are committed to it, before reporting completion of the write
-(cases~\ref{item:flush1}, \ref{item:flush2} and~\ref{item:flush3}) or the flush
-(case~\ref{item:flush4}).  Failure to do so can cause data loss
-in case of a crash.
+(cases~\ref{item:flush1}, \ref{item:flush2}, \ref{item:flush3}
+and~\ref{item:flush4}) or the flush (case~\ref{item:flush5}).  Failure to do so
+can cause data loss in case of a crash.
 
 If the driver changes \field{writeback} between the submission of the write
 and its completion, the write could be either volatile or stable when
@@ -1239,7 +1250,7 @@ \subsubsection{Legacy Interface: Device Operation}\label{sec:Device Types / Bloc
 even when only the status byte was actually written.
 \end{note}
 
-The \field{reserved} field was previously called \field{ioprio}.  \field{ioprio}
+The \field{flags} field was previously called \field{ioprio}.  \field{ioprio}
 is a hint about the relative priorities of requests to the device:
 higher numbers indicate more important requests.
 
@@ -1334,9 +1345,9 @@ \subsubsection{Legacy Interface: Framing Requirements}\label{sec:Device Types /
 
 \begin{itemize}
 \item MUST use a single 8-byte descriptor containing \field{type},
-  \field{reserved} and \field{sector}, followed by descriptors
-  for \field{data}, then finally a separate 1-byte descriptor
-  for \field{status}.
+  \field{flags} (previously \field{ioprio}) and \field{sector},
+  followed by descriptors for \field{data}, then finally a
+  separate 1-byte descriptor for \field{status}.
 
 \item For SCSI commands there are additional constraints.
   \field{sense} MUST reside in a
-- 
2.56.1

