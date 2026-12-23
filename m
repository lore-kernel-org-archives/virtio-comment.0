Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039274;
	b=CmZIr2c/q5gcCQPbBja5R2Z9aYADJCfap6iO8X/t8TK9zrU8GJW4TIKtsPVv827vfHks
	 DVzq/OU9hqhzJaPj2lRGwX54dv7uQYvVrGdkTF7b9e/rW7XTJWEidwpxH0c2utFwkdypD
	 /xApFbNHv/PIt8UTkjGrKYxh8mMiDyVvCXERKeCfsIIFvjFkebALbSY13iTZ5liJ8+894
	 lWR7td7Vs9ZneiLk3uNHUL4LAkme8Gb6UcSYtT1iww4iCM0INphBSnKskm1cWnbePe28f
	 L7F2QUqE2jSA1puS/KkMwdAHK7Wb+NlX/EM3/Faiwp3fQ8V2psv3TXUl2aNJ5jrGoUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039274;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Transfer-Encoding;
	bh=Wta7dBD5F9VAZDp3KfSCIfD9gLwBQxWJQvmZw1oXiXQ=;
	b=45B8n8LhAxHFtrez7RyVWNHkrS5M0QB+L9U7XGvu7KIsZjKIjsolqYcUj72Qc8kD6Ax2
	 SUepDPLhl4PK46bO7PtV579LQiWMuNfNkY0tEWSuxcnMPrq1jdxiCi7/MglMtVgjl0ZVP
	 Hqc4kyTZu2auMlQcUa4gw8kKzBD5y9+eHXmwaDzwvGazjZTn3b4Bb9CGywH233lgQA8nB
	 TV6xe0ay4RcDP9rAL096YZvA7+fZ4Pwy0TeCi7xXdf/nlUsTRL0xEFfo429o1ufpDMyPi
	 ozoK88IYzmbunRF9j3zBPqZ9MZuhQBxpjjXotMZkwGoPOR3sVKmsXRQkd8W8+4CWMcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AAFkR5AM;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBE8606A31F
	for <virtio-comment@lists.linux.dev>; Wed, 23 Dec 2026 15:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACBE8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AAFkR5AM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798039272;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Wta7dBD5F9VAZDp3KfSCIfD9gLwBQxWJQvmZw1oXiXQ=;
	b=AAFkR5AMJYBZ/tbbM7ZD17Q9wuye0TK+p8dPfGhq4s1IDcauwmGdl7lss0uNNajF2Mso+e
	Ut8GdryhnzlWB4IfmhUGOzoAVUbrMoEITSTnlcQeeYRPav95p9G+0je+SYLQjyHYiyVJMY
	vbQDYqM/s2uDtp6hHqlt7AgBuQE4Ax4=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-182-YxrxLlGHPFWemFu5C847vw-1; Wed, 23 Dec 2026 15:21:10 +0000
X-MC-Unique: YxrxLlGHPFWemFu5C847vw-1
X-Mimecast-MFC-AGG-ID: YxrxLlGHPFWemFu5C847vw_1798039269
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-926510958b2so14237126d6.0
        for <virtio-comment@lists.linux.dev>; Wed, 23 Dec 2026 07:21:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039269; x=1798644069;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wta7dBD5F9VAZDp3KfSCIfD9gLwBQxWJQvmZw1oXiXQ=;
        b=sWu3q8JRCoD8a0whSo1DfsG1BX9ROI62G+VxHYWj47KBnG7lIxAVYAOrOsjfi3xRkK
         Cvi/Bjsww3SazHRFUbnSz+gdfN9eI7IZMOOAoWes8HzLndd9qYVX/An7ria3V8SdKEyM
         n1wj2R/iGkXTsqO5zNyyiaGGsOP+Lbs+BuWCfVA/Deg6Nk5ubDQrxbi9c2opKuMqzx9k
         7OJcAYe89bHmjyfiU1k3XRYKSo9QHB77XY8zdCR+GX992fxOjikk3goEwQCKsg6XC75+
         ShXxxGTwzNQ9hBDfIdETlKi+J5ndaoiXnASlzYFFLI5VmpTVY8WPhqPaf5HJmpNOrTg4
         v2Eg==
X-Gm-Message-State: AB4q+uEYiOiI9vXYoDRpNpm2S0evsT7ROKSVrZOWRwod6mdLQQZODZqR
	7YEiSWOiMxvuT8Yb9hI2WFlazEZZn7qhPR0WBG09srcjOHpG6XTOrf/0T5pRDfbGFsr4nkODAa3
	ucJKSS2NPHo/xkMa+5CxOWcxuqeKJLYyafuhguuQ7ypK+v0QoqiOMJ8do0xQD20bY22Yopg6bNN
	VD7VNj8lcml69CBdYEhqgO/s3lS+k8orQcBMAzqsN1nBaFjzG3hozeSQ==
X-Gm-Gg: AZFdTZe9H3kWonCBgF3ilPjP0T22Ws0Ycf2ygCBUb9jGqpMfWzUziO5+6NMXIK4XqyU
	JiNFt3nqc7oDaqFShjP8QHucOmJKJv4nJeUoiijlvBK0CSHYBu4ErfugW4KR4A/csLAH4BfIDvu
	4E2eVr7i6Rr73gdNoUMgvxMxrEv4lKc23+jylhNYcPqrFZZZAcXNrKPMUVSmOj2o/raFGZadoBp
	63iaXbPzlx92FMQ0WSEcAK//vb0mxIjYkWNLzLePw0uZV/stZfc7a2Tyg==
X-Received: by 2002:a05:6214:d67:b0:924:6ef2:f92e with SMTP id 6a1803df08f44-9249fbed414mr111313886d6.4.1798039268770;
        Wed, 23 Dec 2026 07:21:08 -0800 (PST)
X-Received: by 2002:a05:6214:d67:b0:924:6ef2:f92e with SMTP id
 6a1803df08f44-9249fbed414mr111313236d6.4.1798039268144; Wed, 23 Dec 2026
 07:21:08 -0800 (PST)
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <ayvgUvYr7xbckAuz@redhat.com>
In-Reply-To: <ayvgUvYr7xbckAuz@redhat.com>
From: Dorinda Bassey <dbassey@redhat.com>
Date: Wed, 23 Dec 2026 16:20:57 +0100
X-Gm-Features: Aa3M54qY7Odctborq796bi4FVWAzig3ALfAeqqdw_MHM_i_Mxp6kHKe1LEJoulo
Message-ID: <CACzuRyyAR+Y+XQy6DGsSEU_Ttg+9hHc8wQH44qjfJ9-HBN5CvA@mail.gmail.com>
Subject: Re: [PATCH] virtio-sound: clarify I/O messages for stopped streams
To: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
Cc: virtio-comment@lists.linux.dev, mst@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: E25nQQIcLLGJaz23XdQOLpW0LX5_Ji64Mm0Ra9dYDuU_1798039269
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> The specification does not state whether the driver may place I/O
> messages into the tx/rx queues while a stream is in the STOP state,
> nor what the device must do with them. The PCM lifecycle allows
> STOP -> START and the RELEASE requirements already imply that such
> messages must be kept pending, but this is not stated explicitly.
> Make it explicit: the driver MAY place I/O messages for a stopped
> stream, and the device MUST NOT complete them until the stream is
> started or released.
>
> Signed-off-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>

Reviewed-by: Dorinda Bassey <dbassey@redhat.com>

Thanks!


On Wed, Dec 23, 2026 at 3:53=E2=80=AFPM Matias Ezequiel Vara Larsen
<mvaralar@redhat.com> wrote:
>
> The specification does not state whether the driver may place I/O
> messages into the tx/rx queues while a stream is in the STOP state,
> nor what the device must do with them. The PCM lifecycle allows
> STOP -> START and the RELEASE requirements already imply that such
> messages must be kept pending, but this is not stated explicitly.
>
> Make it explicit: the driver MAY place I/O messages for a stopped
> stream, and the device MUST NOT complete them until the stream is
> started or released.
>
> Signed-off-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
> ---
>  device-types/sound/description.tex        | 15 +++++++++++++++
>  device-types/sound/device-conformance.tex |  1 +
>  device-types/sound/driver-conformance.tex |  1 +
>  3 files changed, 17 insertions(+)
>
> diff --git a/device-types/sound/description.tex b/device-types/sound/desc=
ription.tex
> index bad4415..9746f69 100644
> --- a/device-types/sound/description.tex
> +++ b/device-types/sound/description.tex
> @@ -703,6 +703,21 @@ \subsubsection{PCM I/O Messages}\label{sec:Device Ty=
pes / Sound Device / Device
>  \field{period_bytes}, the completion of such an I/O request can be consi=
dered an
>  elapsed period notification.
>
> +\devicenormative{\subparagraph}{PCM I/O Messages}{Device Types / Sound D=
evice / Device Operation / PCM IO Messages}
> +
> +\begin{itemize}
> +\item If the device receives an I/O message for a stream in the stopped =
state,
> +the device MUST NOT complete the message until the stream is started or
> +released.
> +\end{itemize}
> +
> +\drivernormative{\subparagraph}{PCM I/O Messages}{Device Types / Sound D=
evice / Device Operation / PCM IO Messages}
> +
> +\begin{itemize}
> +\item The driver MAY place I/O messages for a stream into the tx or rx q=
ueue
> +while the stream is in the stopped state.
> +\end{itemize}
> +
>  \paragraph{Output Stream}
>
>  In case of an output stream, the header is followed by a device-readable=
 buffer
> diff --git a/device-types/sound/device-conformance.tex b/device-types/sou=
nd/device-conformance.tex
> index 7b900c2..e51e93b 100644
> --- a/device-types/sound/device-conformance.tex
> +++ b/device-types/sound/device-conformance.tex
> @@ -7,6 +7,7 @@
>  \item \ref{devicenormative:Device Types / Sound Device / Device Operatio=
n / PCM Stream Information}
>  \item \ref{devicenormative:Device Types / Sound Device / Device Operatio=
n / PCM Stream Parameters}
>  \item \ref{devicenormative:Device Types / Sound Device / Device Operatio=
n / PCM Stream Release}
> +\item \ref{devicenormative:Device Types / Sound Device / Device Operatio=
n / PCM IO Messages}
>  \item \ref{devicenormative:Device Types / Sound Device / Device Operatio=
n / PCM Output Stream}
>  \item \ref{devicenormative:Device Types / Sound Device / Device Operatio=
n / PCM Input Stream}
>  \item \ref{devicenormative:Device Types / Sound Device / Device Operatio=
n / Channel Map Information}
> diff --git a/device-types/sound/driver-conformance.tex b/device-types/sou=
nd/driver-conformance.tex
> index 9a910cd..cdaa0c0 100644
> --- a/device-types/sound/driver-conformance.tex
> +++ b/device-types/sound/driver-conformance.tex
> @@ -6,6 +6,7 @@
>  \item \ref{drivernormative:Device Types / Sound Device / Device Initiali=
zation}
>  \item \ref{drivernormative:Device Types / Sound Device / Item Informatio=
n Request}
>  \item \ref{drivernormative:Device Types / Sound Device / Device Operatio=
n / PCM Stream Parameters}
> +\item \ref{drivernormative:Device Types / Sound Device / Device Operatio=
n / PCM IO Messages}
>  \item \ref{drivernormative:Device Types / Sound Device / Device Operatio=
n / PCM Output Stream}
>  \item \ref{drivernormative:Device Types / Sound Device / Device Operatio=
n / PCM Input Stream}
>  \item \ref{drivernormative:Device Types / Sound Device / Device Operatio=
n / Control Element Value}
> --
> 2.56.1
>
>
