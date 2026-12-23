Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037598;
	b=yaH5fVAGAP2dlGK1F0W7MXrTthdQ4xp1aTDWpMAW6YAUY1cxv/HNGvaxZaoZMIPFyTo4
	 /aGX9L02pJRmGCFYNJMHZ/urf/LZweCU5CjkjWaP+G8l7kMVGMqDgfoC2GlX91RouNvB1
	 mCqmh1qvSkfjLtX2x6kQ6YO6mSyd82kPLvQCGY1zbZoEATs8StzLpO4VCPH8K/iEBtvPu
	 0KXB7UuMJY7dJ8qJ8hLX5ZhOhxoCMGirW6MFnRgJRVZxYbLIE51WIMFtBbe3pbGrXCXbe
	 sg09Jqznz0jGlUbLBPJOsBWdlJsGimu4uCUUXVRCSNMBUN1fl7zugl4GYV27MqDw/PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037598;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=IkhfGpOf8HGGef5QJxw/3WRDz3wPfMZDfpJAjeKYZvA=;
	b=KJ8IUVnTuiVUagjW1aTuVJN9fYiixRGVXeLQ7qpIWX5hjwgUiEoa0f9le76kGikrEi2P
	 0KbHrzZlPjPWu8779AhvEXQoxW6bvulMfeDihH3B/7BpGFA2MyQEoFDK+kWyQCBpN3/Al
	 vPZUn5Pa2rpK5xFPPSAge0EaZh2R2IHb9BllGaRtXOxbIhVq4RWMmQUkCEx/1ozOgr7Rc
	 JbBQ8qKMQT4Y9YERQ7brDRH/3Ofck+S0V0JfpBoUmfhaVaWor/gkPhGjgEpUa5K5FiaO0
	 WND40nH5eD/V85cqFd/pP7lOAlGVmnVuKXvO1B+b5HiUpz/QkQJG4DRiuKEA1A0BKiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GN5LJCvP;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916A2606A31A
	for <virtio-comment@lists.linux.dev>; Wed, 23 Dec 2026 14:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 916A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GN5LJCvP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798037596;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=IkhfGpOf8HGGef5QJxw/3WRDz3wPfMZDfpJAjeKYZvA=;
	b=GN5LJCvPkaE9NWPBHjyWHd9wvsO26aoWNAeJub89rBvvyUM1SfaNra37IftfFe5DFfwcoh
	Ina8nyy4q62fnQqTlUvJztS/CMlBtytOBetY0XpWHejnXf7AMSY4Bp8r2UEYoMt9R/avEo
	+rV7e4Fv1B0NM1Q+oojSokM4VlPslyU=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-644-rrPBCRm6OjuegUqwLhMz8w-1; Wed, 23 Dec 2026 14:53:14 +0000
X-MC-Unique: rrPBCRm6OjuegUqwLhMz8w-1
X-Mimecast-MFC-AGG-ID: rrPBCRm6OjuegUqwLhMz8w_1798037593
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa7b42477so3107235eec.1
        for <virtio-comment@lists.linux.dev>; Wed, 23 Dec 2026 06:53:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798037593; x=1798642393;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IkhfGpOf8HGGef5QJxw/3WRDz3wPfMZDfpJAjeKYZvA=;
        b=aV93Q+fLTEvZFBWT2yHZXylCj9do9vcKI8ZJbpr7hjqopzo0RfzFzY/EuY164EumLE
         cXEosWGdIfINwwC+3wVKQmkg2tH0ZJ0UcW/4kEwmO4/OVTX5qSl1GyzNYan+ET9+SHDX
         Attd7cM6fFnlxQAMekcfKwnbhlRoxLozDaeU/P1YiSOcvbRNeZHRieq0sZFEiR1Vm/6U
         wromYv8F7BwHJAG0nWXsurEVLUOjeztECoJz4kN6HpcIM7aKKCJpcp2+oZ+w6ruHVHkv
         Cdy+cYldnmHenyOLoFuT2AVVWcPN4OlWml/Re91D/AaDbqOUNHhRyXNPpRm9n7c/mRA8
         dRng==
X-Gm-Message-State: AB4q+uHP9H1RQrm4NjR6Zgd5mSuVFAb/o6V49wqBVdfWjV9q0mzJ+4g0
	k95R25uaffbGJtvGBE8j80td5kQX3OKbmmK68gR4Unt1673kPP0coOwLh1CAwPwcY4QpnIVPDuT
	9dusaGE9Sj+3sAx0u8srVGJEr14gmwK9COipgFfWKZtsNbIoLmQIgrX6A5fhXpsWLmhyDkB+87P
	EfSqQ5uU0Cnuh531paVtI4tMnM71NmEkOO/YaTd3K6rkr0DV4kDf7l
X-Gm-Gg: AZFdTZcweAu9r8KdGtCN9Q4uGPQ5AXhK3CdaNkOf55DpUOb9O7QDRAQ4PpbfCt5VaJi
	yCQQwjrInT4VoEP71M+UPGRiV3IKVHPhWxCyF4I9Gbfh6sCD/FA/PVvUrlvaiQ8vgX2ux78f7Rb
	xOywMwv/4J4ynZD9Aer0s1TOOl2szERUjvYwnBsuwJUnwb1fJFfWFJSMnJd/UyAbPr6rMP1q611
	b4knfXLhpQNR6x/7cp8qxoePjouOPzq/E1gBpCqsATfRXUJkXhpcX4W//UzSahD+43JLksdGYd5
	J/6/hnmOOFHxqNONv/RhOJeVJ5idqgbTZOAzNF/Bc1fhARjUSk5th9Vczr5HFKw1qwKvBeLoves
	0lSSI2oDyPxCwJE5RX/77GtX0Vvw63KofE2p2hfpOisrUs20W+326Ebov2A==
X-Received: by 2002:a05:7301:2f85:b0:38a:abc3:9e67 with SMTP id 5a478bee46e88-38b27967bf8mr8103353eec.27.1798037593065;
        Wed, 23 Dec 2026 06:53:13 -0800 (PST)
X-Received: by 2002:a05:7301:2f85:b0:38a:abc3:9e67 with SMTP id 5a478bee46e88-38b27967bf8mr8103291eec.27.1798037592375;
        Wed, 23 Dec 2026 06:53:12 -0800 (PST)
Received: from redhat.com ([2800:810:577:6cd:2d4f:a9cc:70e3:a362])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm46474391eec.12.2026.12.23.06.53.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:53:11 -0800 (PST)
Date: Wed, 23 Dec 2026 15:53:06 +0100
From: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
To: virtio-comment@lists.linux.dev
Cc: mst@redhat.com, dbassey@redhat.com, mvaralar@redhat.com
Subject: [PATCH] virtio-sound: clarify I/O messages for stopped streams
Message-ID: <ayvgUvYr7xbckAuz@redhat.com>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: idD8Yhb8SibcmyQIPxUbyzfWCpPHNfrsvleo4xoyKLo_1798037593
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The specification does not state whether the driver may place I/O
messages into the tx/rx queues while a stream is in the STOP state,
nor what the device must do with them. The PCM lifecycle allows
STOP -> START and the RELEASE requirements already imply that such
messages must be kept pending, but this is not stated explicitly.

Make it explicit: the driver MAY place I/O messages for a stopped
stream, and the device MUST NOT complete them until the stream is
started or released.

Signed-off-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
---
 device-types/sound/description.tex        | 15 +++++++++++++++
 device-types/sound/device-conformance.tex |  1 +
 device-types/sound/driver-conformance.tex |  1 +
 3 files changed, 17 insertions(+)

diff --git a/device-types/sound/description.tex b/device-types/sound/description.tex
index bad4415..9746f69 100644
--- a/device-types/sound/description.tex
+++ b/device-types/sound/description.tex
@@ -703,6 +703,21 @@ \subsubsection{PCM I/O Messages}\label{sec:Device Types / Sound Device / Device
 \field{period_bytes}, the completion of such an I/O request can be considered an
 elapsed period notification.
 
+\devicenormative{\subparagraph}{PCM I/O Messages}{Device Types / Sound Device / Device Operation / PCM IO Messages}
+
+\begin{itemize}
+\item If the device receives an I/O message for a stream in the stopped state,
+the device MUST NOT complete the message until the stream is started or
+released.
+\end{itemize}
+
+\drivernormative{\subparagraph}{PCM I/O Messages}{Device Types / Sound Device / Device Operation / PCM IO Messages}
+
+\begin{itemize}
+\item The driver MAY place I/O messages for a stream into the tx or rx queue
+while the stream is in the stopped state.
+\end{itemize}
+
 \paragraph{Output Stream}
 
 In case of an output stream, the header is followed by a device-readable buffer
diff --git a/device-types/sound/device-conformance.tex b/device-types/sound/device-conformance.tex
index 7b900c2..e51e93b 100644
--- a/device-types/sound/device-conformance.tex
+++ b/device-types/sound/device-conformance.tex
@@ -7,6 +7,7 @@
 \item \ref{devicenormative:Device Types / Sound Device / Device Operation / PCM Stream Information}
 \item \ref{devicenormative:Device Types / Sound Device / Device Operation / PCM Stream Parameters}
 \item \ref{devicenormative:Device Types / Sound Device / Device Operation / PCM Stream Release}
+\item \ref{devicenormative:Device Types / Sound Device / Device Operation / PCM IO Messages}
 \item \ref{devicenormative:Device Types / Sound Device / Device Operation / PCM Output Stream}
 \item \ref{devicenormative:Device Types / Sound Device / Device Operation / PCM Input Stream}
 \item \ref{devicenormative:Device Types / Sound Device / Device Operation / Channel Map Information}
diff --git a/device-types/sound/driver-conformance.tex b/device-types/sound/driver-conformance.tex
index 9a910cd..cdaa0c0 100644
--- a/device-types/sound/driver-conformance.tex
+++ b/device-types/sound/driver-conformance.tex
@@ -6,6 +6,7 @@
 \item \ref{drivernormative:Device Types / Sound Device / Device Initialization}
 \item \ref{drivernormative:Device Types / Sound Device / Item Information Request}
 \item \ref{drivernormative:Device Types / Sound Device / Device Operation / PCM Stream Parameters}
+\item \ref{drivernormative:Device Types / Sound Device / Device Operation / PCM IO Messages}
 \item \ref{drivernormative:Device Types / Sound Device / Device Operation / PCM Output Stream}
 \item \ref{drivernormative:Device Types / Sound Device / Device Operation / PCM Input Stream}
 \item \ref{drivernormative:Device Types / Sound Device / Device Operation / Control Element Value}
-- 
2.56.1

