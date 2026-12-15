Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306146;
	b=xFuB/4A7aIN0bn4fTxXiPoq2hPpenqO5+OcUuQ7Bgv6G0QgM1ekk+aolNTFLEnsot2Jp
	 c0L5vww4HGpkb5sEbIHrJchp6m5Y/D6xpqY2jYw1V4DM1LJJN096q1+GOqT8l3rdGd8HZ
	 vtkBI6cblHqF4TW6jW3lFxRCmaTKCsXP1OWoRsSmu6Vu388MxHxTAwZvk5mIcBf1UPnF7
	 OoGtslUgJ/K9PGfB68lM8qySDBOT0jLmmUW4S0bxRINFQLpfFkLsJuiJadXMCUzCijsfk
	 cib6cpUzNNqPhZTWZQfXPrz/A01w8ITCGbra4PSegFxXWDy6JX6bWUlXZ1szKD/I6NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=Ew9QWWIRMhRfsbOmnlT7c7nAPPXG6NsuCrSvSgU7qHg=;
	b=unemQx1KZbpUEynleoHxr9VCw8jAMl4UycgX+AOFc8HBnhodV0o2g9UoLi8Qpqx03GJm
	 PN9+/sqQYld8vU1TSAF5+6/xVS8oy6iB/1ZfryBcszKs7G7p+hhDCaRS44bYvvPSvRrCm
	 DIDZMcr+AZd7pB2gYFlaRgPbS5vdaIuaIr5omDDzS/ZdrKNgMuY0IMURhM1hy5ScW4ngI
	 Iz8DBTLx6mbMRTjsy+3RDLdo7+HnnUQT4noS1oKzgCx8mvXm3Jfzgt8p1E9uiU4+c/DC+
	 eldGhtl7mt4j47Qi0FGyh/wGlE9bAhqExZX7BnKtA7D96OiWNcv6+f98Pth6d9mA9fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jBfp5VEJ;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D3F606A336
	for <virtio-comment@lists.linux.dev>; Tue, 15 Dec 2026 03:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75D3F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jBfp5VEJ
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-58032f0f20fso375831b6e.3
        for <virtio-comment@lists.linux.dev>; Mon, 14 Dec 2026 19:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797306144; x=1797910944; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ew9QWWIRMhRfsbOmnlT7c7nAPPXG6NsuCrSvSgU7qHg=;
        b=jBfp5VEJjK9873Ra+kGvXM1Qlip95ITBIaD008y+C9Ts22WlZyFJxrNXbvBNrRNkIB
         5u6m21HSskQMKeBYpLjRxzw9VDOOqSAsKLNosxZvGgWeui/6xNImqYH6SYiM+wQ97nVn
         7/Vv/VIPLpbgKPA4WS5W8uIxMPaQjTJ7UtqYykdCv2lgXiIMMvghzJdbAxdtUE5nK1zL
         MsLcXI4165/8NoPuGeKeO0gIF+hPFYovV5gBQGBwj/8A8LkzqWfYpQpvv3/i6NRJKxjO
         qT71+Op3A7We/FrHlqE4F3z5jIw7TdJMHEso2gaaD5bceBh78PexMilMMjABENSQ5Jns
         tmbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306144; x=1797910944;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ew9QWWIRMhRfsbOmnlT7c7nAPPXG6NsuCrSvSgU7qHg=;
        b=LSfoAv8GTFIlZXDNmbeTXD0r4ipseLrlp1NqGFwUbVCergS+UXhC3HxmcUWYePp8Ts
         NfUkn4xyXix76l28irMvXLt0ULTrSk8FodMvIjsSxsgbH4LWGbckYzcqN4sNMSBsjyht
         p4KtC5+47C4yM5kMZSGYUnmXHc3ab7hZj1hVcSrKHEbZrTBB6d7jsEWA+1BypxPtuVuW
         pxnAxQYB3CqO5bso3b9aREknClbN8urH1JBcXanlJPNeAjV8lGG2rGQD9B6cJhziJwIx
         /xQ5syKDWAtuNbSWD5US38dobkPOYJJIEcFi/LFK55HFOvnSvMEFw6ekzdYENf6EsrtI
         H9vw==
X-Gm-Message-State: APuU4Z/zfo24bmyGY4Q9igKVx/+4fv5yAmacWE+bO0PvsbQr7m+7KETe
	pjvX5HdjnCeyMQ3fJ0fEJ4rhn2SVEKFRogeHifFUGnls+Y4eEalJb8CsdUMkht1drM4z5MD4XAn
	0JJipEgDmwr+q94kjeDwefmc1tIwEL/NQkcNRLl+HM8c12NwFuz9GTZdhNdCAzPGiMY4y+B02Df
	DHqAQivCCHesQMwFUutZbguAuKOhiMdgPvBFxTUGTY77j7h+8XQVHx7k3cvtP2HA+dN1OwbFnBM
	Q==
X-Received: from oigu12-n2.prod.google.com ([2002:a05:6809:5cc:20b0:56f:c5e6:c78f])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:6ecb:b0:4d6:90f4:48b1 with SMTP id 5614622812f47-580409220f2mr863916b6e.51.1797306144071;
 Mon, 14 Dec 2026 19:42:24 -0800 (PST)
Date: Tue, 15 Dec 2026 03:42:22 +0000
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215034222.3075178-1-souravpanda@google.com>
Subject: [PATCH] virtio-pmem: add VIRTIO_PMEM_F_DISCARD
From: Sourav Panda <souravpanda@google.com>
To: virtio-comment@lists.linux.dev
Cc: mst@redhat.com, cohuck@redhat.com, stefanha@redhat.com, 
	pankaj.gupta.linux@gmail.com, tstark@microsoft.com, david@kernel.org, 
	jasowangio@gmail.com, eperezma@redhat.com, xuanzhuo@linux.alibaba.com, 
	djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, souravpanda@google.com, 
	virtualization@lists.linux.dev, nvdimm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

A virtio-pmem driver can ask the device to flush the persistent memory
region, but it cannot tell the device that part of the region is no
longer needed.  The device has to keep backing every page the driver
has ever written for as long as the device exists.

Add a discard request, negotiated with the new feature bit
VIRTIO_PMEM_F_DISCARD (1):

- The device configuration gains discard_granularity, the alignment of
  the offset and length of a discarded range, and max_discard_extents,
  the number of ranges one request can carry.  The fields only exist if
  the feature is offered.

- The new request type VIRTIO_PMEM_REQ_TYPE_DISCARD (1) carries a count
  and that many {offset, len} extents, relative to the start of the
  region.  The device checks the whole request before it discards
  anything.  After a successful request the ranges read as zeroes.

- The status in struct virtio_pmem_resp gets named values, so that the
  device can tell an invalid request from an I/O error.

The specification so far said that the device returns "-1" when a flush
fails.  Existing devices return 1 and existing drivers treat any
non-zero value as a failure, so say that instead.  1 is now named
VIRTIO_PMEM_RESP_TYPE_EIO.

The section on security already recommends against letting the driver
evict parts of a backing region that is shared between devices.  Say
that such a device should not offer the feature.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
Companion Linux driver series:
https://lore.kernel.org/linux-mm/20261214030448.2826328-1-souravpanda@google.com/

 device-types/pmem/description.tex        | 134 ++++++++++++++++++++++-
 device-types/pmem/device-conformance.tex |   1 +
 device-types/pmem/driver-conformance.tex |   1 +
 3 files changed, 134 insertions(+), 2 deletions(-)

diff --git a/device-types/pmem/description.tex b/device-types/pmem/description.tex
index bfbd152..b6645f7 100644
--- a/device-types/pmem/description.tex
+++ b/device-types/pmem/description.tex
@@ -27,6 +27,9 @@ \subsection{Feature bits}\label{sec:Device Types / PMEM Device / Feature bits}
 \begin{description}
 \item[VIRTIO_PMEM_F_SHMEM_REGION (0)] The guest physical address range will be
 indicated as a shared memory region.
+\item[VIRTIO_PMEM_F_DISCARD (1)] The device supports the discard request
+(VIRTIO_PMEM_REQ_TYPE_DISCARD) to release the backing store of ranges of the
+persistent memory region.
 \end{description}
 
 \subsection{Device configuration layout}\label{sec:Device Types / PMEM Device / Device configuration layout}
@@ -35,6 +38,9 @@ \subsection{Device configuration layout}\label{sec:Device Types / PMEM Device /
 struct virtio_pmem_config {
 	le64 start;
 	le64 size;
+	le64 discard_granularity;
+	le32 max_discard_extents;
+	le32 reserved;
 };
 \end{lstlisting}
 
@@ -44,8 +50,19 @@ \subsection{Device configuration layout}\label{sec:Device Types / PMEM Device /
 
 \item[\field{size}] contains the length of this address range, if
 VIRTIO_PMEM_F_SHMEM_REGION has not been negotiated.
+
+\item[\field{discard_granularity}] is the alignment, in bytes, of the offset
+and of the length of a discard extent. Cannot change.
+
+\item[\field{max_discard_extents}] is the maximum number of extents in a
+single discard request. Cannot change.
+
+\item[\field{reserved}] is reserved for future use.
 \end{description}
 
+The fields \field{discard_granularity}, \field{max_discard_extents} and
+\field{reserved} only exist if VIRTIO_PMEM_F_DISCARD is offered.
+
 \subsection{Device Initialization}\label{sec:Device Types / PMEM Device / Device Initialization}
 
 The device indicates the guest physical address to the driver in one of two ways:
@@ -56,7 +73,8 @@ \subsection{Device Initialization}\label{sec:Device Types / PMEM Device / Device
 
 The driver determines the start address and size of the persistent memory region in preparation for reading or writing data.
 
-The driver initializes req_vq in preparation for making flush requests.
+The driver initializes req_vq in preparation for making flush requests, and
+discard requests if VIRTIO_PMEM_F_DISCARD has been negotiated.
 
 \devicenormative{\subsubsection}{Device Initialization}{Device Types / PMEM Device / Device Initialization}
 
@@ -69,6 +87,12 @@ \subsection{Device Initialization}\label{sec:Device Types / PMEM Device / Device
 \field{start} to the absolute address and \field{size} to the size of the
 address range, in bytes.
 
+If the device offers VIRTIO_PMEM_F_DISCARD, it MUST set
+\field{discard_granularity} to a power of two, MUST set
+\field{max_discard_extents} to a value between 1 and 65535 inclusive, and
+MUST set \field{reserved} to zero. The device MUST NOT change
+\field{discard_granularity} or \field{max_discard_extents}.
+
 \drivernormative{\subsubsection}{Device Initialization}{Device Types / PMEM Device / Device Initialization}
 
 If VIRTIO_PMEM_F_SHMEM_REGION has been negotiated, the driver MUST query
@@ -78,6 +102,13 @@ \subsection{Device Initialization}\label{sec:Device Types / PMEM Device / Device
 If VIRTIO_PMEM_F_SHMEM_REGION has not been negotiated, the driver MUST read the
 physical address ranges from \field{start} and \field{stop}.
 
+If VIRTIO_PMEM_F_DISCARD is not offered, the driver MUST NOT read
+\field{discard_granularity}, \field{max_discard_extents} or \field{reserved}.
+The driver MUST ignore \field{reserved}.
+
+The driver SHOULD NOT accept VIRTIO_PMEM_F_DISCARD if it cannot discard in
+units of \field{discard_granularity}.
+
 \subsection{Driver Operations}\label{sec:Device Types / PMEM Driver / Driver Operation / Request Queues}
 
 Requests have the following format:
@@ -94,15 +125,105 @@ \subsection{Driver Operations}\label{sec:Device Types / PMEM Driver / Driver Ope
 
 \begin{lstlisting}
 #define VIRTIO_PMEM_REQ_TYPE_FLUSH      0
+#define VIRTIO_PMEM_REQ_TYPE_DISCARD    1
+\end{lstlisting}
+
+A flush request consists of struct virtio_pmem_req only.
+
+If VIRTIO_PMEM_F_DISCARD has been negotiated, the driver can send discard
+requests. A discard request tells the device that the contents of some ranges
+of the persistent memory region are no longer needed, so that the device can
+release the resources backing them. A discard request has the following
+format:
+
+\begin{lstlisting}
+struct virtio_pmem_discard_extent {
+        le64 offset;
+        le64 len;
+};
+
+struct virtio_pmem_discard_req {
+        le32 type;
+        le16 flags;
+        le16 count;
+        struct virtio_pmem_discard_extent extents[];
+};
 \end{lstlisting}
 
+\begin{description}
+\item[\field{type}] is VIRTIO_PMEM_REQ_TYPE_DISCARD.
+\item[\field{flags}] is reserved for future use.
+\item[\field{count}] is the number of entries in \field{extents}.
+\item[\field{extents}] are the ranges to discard. \field{offset} is the
+offset of a range in bytes from the start of the persistent memory region,
+and \field{len} is its length in bytes.
+\end{description}
+
+Once a discard request has completed successfully, the ranges read as zeroes
+until they are written again.
+
+\drivernormative{\subsubsection}{Driver Operation: Discard}{Device Types / PMEM Device / Driver Operation / Discard}
+
+The driver MUST NOT send a VIRTIO_PMEM_REQ_TYPE_DISCARD request unless
+VIRTIO_PMEM_F_DISCARD has been negotiated.
+
+The driver MUST set \field{flags} to zero.
+
+The driver MUST set \field{count} to a value between 1 and
+\field{max_discard_extents} inclusive and MUST provide \field{count} entries in
+\field{extents}.
+
+For each entry in \field{extents}, the driver MUST ensure that \field{len} is
+non-zero, that \field{offset} and \field{len} are multiples of
+\field{discard_granularity}, and that \field{offset} + \field{len} does not
+overflow and does not exceed the size of the persistent memory region.
+
+The driver MUST NOT access a range between making a discard request that
+covers it available to the device and the device using that request.
+
 \subsection{Device Operations}\label{sec:Device Types / PMEM Driver / Device Operation}
 \devicenormative{\subsubsection}{Device Operation: Virtqueue flush}{Device Types / PMEM Device / Device Operation / Virtqueue flush}
 
 The device MUST ensure that all writes completed before a flush request persist across device reset and power failure before completing the flush request.
 
+\devicenormative{\subsubsection}{Device Operation: Virtqueue discard}{Device Types / PMEM Device / Device Operation / Virtqueue discard}
+
+If VIRTIO_PMEM_F_DISCARD has not been negotiated, the device MUST NOT discard
+any range, and SHOULD fail a discard request with
+VIRTIO_PMEM_RESP_TYPE_ENOTSUP.
+
+The device MUST fail a discard request with VIRTIO_PMEM_RESP_TYPE_EINVAL,
+without discarding any range, if any of the following is true:
+\begin{itemize}
+\item \field{flags} is not zero;
+\item \field{count} is zero or greater than \field{max_discard_extents};
+\item the request does not contain \field{count} entries in \field{extents};
+\item for any entry, \field{len} is zero, \field{offset} or \field{len} is
+not a multiple of \field{discard_granularity}, or the range does not lie
+within the persistent memory region.
+\end{itemize}
+
+The device MUST NOT change the contents of the persistent memory region
+outside the ranges of a discard request.
+
+Before the device completes a discard request with VIRTIO_PMEM_RESP_TYPE_OK,
+it MUST ensure that every range of the request reads as zeroes.
+
+If the device fails to discard a range, it MUST complete the request with
+VIRTIO_PMEM_RESP_TYPE_EIO. Any part of the ranges of that request then
+contains either its previous contents or zeroes.
+
+A completed discard request is persistent in the same way as a completed
+write: the device MUST ensure that it persists across device reset and power
+failure before completing a later flush request.
+
 \subsubsection{Device Operations}\label{sec:Device Types / PMEM Driver / Device Operation / Virtqueue return}
 \begin{lstlisting}
+#define VIRTIO_PMEM_RESP_TYPE_OK        0
+#define VIRTIO_PMEM_RESP_TYPE_EIO       1
+#define VIRTIO_PMEM_RESP_TYPE_EINVAL    2
+#define VIRTIO_PMEM_RESP_TYPE_ENOTSUP   3
+
 struct virtio_pmem_resp {
         le32 ret;
 };
@@ -112,7 +233,12 @@ \subsubsection{Device Operations}\label{sec:Device Types / PMEM Driver / Device
 
 \devicenormative{\subsubsection}{Device Operation: Virtqueue return}{Device Types / PMEM Device / Device Operation / Virtqueue return}
 
-The device MUST return "0" for success and "-1" for failure.
+For a flush request, the device MUST return VIRTIO_PMEM_RESP_TYPE_OK for
+success and a non-zero value for failure.
+
+For a discard request, the device MUST return VIRTIO_PMEM_RESP_TYPE_OK for
+success and one of VIRTIO_PMEM_RESP_TYPE_EIO, VIRTIO_PMEM_RESP_TYPE_EINVAL or
+VIRTIO_PMEM_RESP_TYPE_ENOTSUP for failure.
 
 \subsection{Possible security implications}\label{sec:Device Types / PMEM Device / Possible Security Implications}
 
@@ -153,3 +279,7 @@ \subsubsection{Prevent cache eviction}\label{sec:Device Types / PMEM Device / Po
 cache side channel attacks if backing region is shared (SHARED)
 between mutliple devices. Though if we use per device backing file with
 shared mapping this countermeasure is not required.
+
+A device whose backing region is shared with another device should not offer
+VIRTIO_PMEM_F_DISCARD: a discard would also remove the data seen through the
+other device.
diff --git a/device-types/pmem/device-conformance.tex b/device-types/pmem/device-conformance.tex
index e06862c..d13e86c 100644
--- a/device-types/pmem/device-conformance.tex
+++ b/device-types/pmem/device-conformance.tex
@@ -5,5 +5,6 @@
 \begin{itemize}
 \item \ref{devicenormative:Device Types / PMEM Device / Device Initialization}
 \item \ref{devicenormative:Device Types / PMEM Device / Device Operation / Virtqueue flush}
+\item \ref{devicenormative:Device Types / PMEM Device / Device Operation / Virtqueue discard}
 \item \ref{devicenormative:Device Types / PMEM Device / Device Operation / Virtqueue return}
 \end{itemize}
diff --git a/device-types/pmem/driver-conformance.tex b/device-types/pmem/driver-conformance.tex
index 620804c..054c2ac 100644
--- a/device-types/pmem/driver-conformance.tex
+++ b/device-types/pmem/driver-conformance.tex
@@ -4,4 +4,5 @@
 
 \begin{itemize}
 \item \ref{drivernormative:Device Types / PMEM Device / Device Initialization}
+\item \ref{drivernormative:Device Types / PMEM Device / Driver Operation / Discard}
 \end{itemize}
-- 
2.56.1.987.g2ec0ab4260-goog

