Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350829;
	b=qp0UNj0UJoNnAip2oSiSacU70H0y9jLLfdROKw9x9Uq5jJA05Ad0T+XnrOUwzgkiHPBa
	 xwKhYR0g6ezZ4ft0A4EKOZYz6LVLmej11OSvtsjGdR+rIj1SH6trlUKJ6uff7RV9lGiJP
	 2ul6VH4tqtNJxKUJUPtxJZLHNPGG0Dokkl4Ro0n/OUpT9hk/mpy8C6jpllXAJEnlP+zos
	 wvsmodGazcKkqvngtbV1OCWra8j7V3VWzu3rxRBpsJrvvoyHskHAOzxkn3aDGw/7ERCtl
	 dmI619vYy9751HyIqmpSBkbRIkvh8+7MztMHh3qD6LsId3m9VkGZ7yyPt+0oe+qDj4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350829;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Transfer-Encoding;
	bh=WTJNowDQ1k6G9lCxeJMWmnAUTscOWXh0/twiFUKmNV4=;
	b=YlJ8uGzI8x9VPek5AN1jaOszSI6mdK6PHICOxXD0W4f08uoYG+Y8t/NQq7HMRiUqI3HX
	 hylwunx31+T30nrb1NHYobXFdboPt1hBi/nOMlMOOJmdHTgSnON5zRB0rd4rgDyQaCoQi
	 rj1Twj0Mw2hc7PF8fXZowDtfHrepHEFkqKXQ0YdjcQ734oxQ9cjB6F6wqHSDN3a06F3zG
	 Q6A8oIhq8uuxIt0mr9G6O5rjEAlqXAI++SBT/FmOLoosuHmV5SFJvK4QqwSbiAbbATkOd
	 9CnmksWiVw/eiSCVxQpmXcPtsgtdFAnpFuDgnT+sPlHh70tKn8o0bLI+pSCFAWZe6uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hq8u98F8;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 912A2606A31D
	for <virtio-comment@lists.linux.dev>; Tue, 15 Dec 2026 16:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 912A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hq8u98F8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797350827;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WTJNowDQ1k6G9lCxeJMWmnAUTscOWXh0/twiFUKmNV4=;
	b=Hq8u98F8ktaKDTwaZcjRQH3ELKdC13IO1CyuAfCiF7cgMu1khxRkQlyxP9rOtE8DO6wTtz
	tUKcD/Z6w0q9BG4nbW1d1rroPMWhWDFwyMmx76uAM0UbQuT6GQwXnzB9EUu2RoPs2UDFol
	/tXPW3F4EQtLxWwwVaJ3cr7vn4mRxrk=
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-516-AmXcRrPFOKG9S4Pw1ZOzbg-1; Tue, 15 Dec 2026 16:07:04 +0000
X-MC-Unique: AmXcRrPFOKG9S4Pw1ZOzbg-1
X-Mimecast-MFC-AGG-ID: AmXcRrPFOKG9S4Pw1ZOzbg_1797350823
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-68069689023so1219157d50.0
        for <virtio-comment@lists.linux.dev>; Tue, 15 Dec 2026 08:07:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350823; x=1797955623;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WTJNowDQ1k6G9lCxeJMWmnAUTscOWXh0/twiFUKmNV4=;
        b=AGCilvLvAFjiELKTBAuSy/C6UcURQZPkxjKzXdmy6dadY0yhaARsi21aArK1yMVBjF
         tGfOMFis9t0aHEw8ffpFEPvutvpTE3/+2bcJqezCDTd0n5kwOa40EgcA6rEUugy7IM1Y
         wmFPhL6w4LYX2ZQPN5+mcpDvge0LS0W+8k0jg3+4V3Os8mJfUSiZu6o6apikD7+SKEJl
         tr188XSMFrPNoojMMCNOFqicET0JbEw0JldC9wLyX5cS3RRh9iLOmfrCXWb/N3xyEHv9
         0IgM9rxYvv0wcjh8/GUeUpBPCMI/5aeU9ZDrNw6y1d9qvBLtEkkqZZOrXmgg1auptwqw
         Ru8Q==
X-Gm-Message-State: AB4q+uE8Gbkp7CpzZqqOKn5KnEVGnXkT36WtopgFpndJ5vI88mAhMT61
	SLw464m3wrFvBBK+xO54GxIX2Zl+8G84xJhCsY1H+2ItrFqvk9GXoCNAlL039LgF8A0OeYP2ENc
	g26sGjdBDfHCslvJleXcC1uyjGrN++tTJHsxXY1ojZbuU8GR8pG5QoaEqy7ECusvDSzvaPTQhem
	IGICyxB5YLQDJgmEw2OpEzUwOSQ1RuLcw6of7PKLDFaGs=
X-Gm-Gg: AZFdTZcfca//6JC6GRuaJd8OZON510A4OOcnY1TpINMtERXK4Somzz8Rh6OMVjvoWxF
	RvGr5snit4BecxGvAePwl5oObCU1l9PYUyQH4LHS7lIWxmkz6nEJkqfP3Kq6pz9LSqh5NKJf6X0
	/q73DOu85UEWHzhQBL//1xrqLDyPpfDZR0pYcNI9ccOUNyH8oSOEtmgBEL
X-Received: by 2002:a05:690e:4092:b0:67d:e7da:4e3 with SMTP id 956f58d0204a3-68067e13957mr3189159d50.25.1797350823357;
        Tue, 15 Dec 2026 08:07:03 -0800 (PST)
X-Received: by 2002:a05:690e:4092:b0:67d:e7da:4e3 with SMTP id
 956f58d0204a3-68067e13957mr3189141d50.25.1797350822807; Tue, 15 Dec 2026
 08:07:02 -0800 (PST)
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com> <20261209104707.5845-2-peter.hilber@oss.qualcomm.com>
In-Reply-To: <20261209104707.5845-2-peter.hilber@oss.qualcomm.com>
From: Albert Esteve <aesteve@redhat.com>
Date: Tue, 15 Dec 2026 17:06:51 +0100
X-Gm-Features: Aa3M54rdz_CHp3tgMU-7Ok-yRbws_HHUL0zGeJ_n0K7iz9pjxE3nKdLb4VX4rrc
Message-ID: <CADSE00JCii2X4bwamtcN=0zPJKrMMeDJtQd281RxGU2MoXTQ2A@mail.gmail.com>
Subject: Re: [PATCH 1/2] content: Reserve ID 52 for vendor-specific devices
To: Peter Hilber <peter.hilber@oss.qualcomm.com>
Cc: virtio-comment@lists.linux.dev, "Michael S . Tsirkin" <mst@redhat.com>, 
	Cornelia Huck <cohuck@redhat.com>, Demi Marie Obenour <demiobenour@gmail.com>, 
	Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, Parav Pandit <parav@nvidia.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
	Matti Moell <matti.moell@oss.qualcomm.com>, Jan Kiszka <jan.kiszka@siemens.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, Trilok Soni <trilok.soni@oss.qualcomm.com>, 
	Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: UgQ0W1sInf556nLmSE2NmkPB-fLUtCuup4u3GuKP0Bw_1797350823
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:57=E2=80=AFAM Peter Hilber
<peter.hilber@oss.qualcomm.com> wrote:
>
> Reserve a single device ID for devices which are not defined by the
> Virtio specification, so that such devices do not use unassigned device
> IDs and do not need a device ID reserved for each of them.
>
> The Linux DCP display driver series is planned as the first user of
> this device ID:
>
> https://lore.kernel.org/all/20261126-jshekhar-v3-dcp-v3-0-f1e9d7505039@os=
s.qualcomm.com/
>
> Suggested-by: Demi Marie Obenour <demiobenour@gmail.com>
> Signed-off-by: Peter Hilber <peter.hilber@oss.qualcomm.com>

Reviewed-by: Albert Esteve <aesteve@redhat.com>

Thanks!

> ---
>  content.tex | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/content.tex b/content.tex
> index 243ce2dde36b..f962a6a2c4d2 100644
> --- a/content.tex
> +++ b/content.tex
> @@ -805,6 +805,8 @@ \chapter{Device Types}\label{sec:Device Types}
>  \hline
>  50         &   Video encoder/decoder device \\
>  \hline
> +52         &   Vendor-specific device \\
> +\hline
>  \end{longtable}
>
>  Some of the devices above are unspecified by this document,
> --
> 2.53.0
>
>
