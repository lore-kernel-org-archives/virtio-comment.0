Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436597;
	b=NHhfncVCJ3ka67AjFTSdKNa/QB/IL2s1rk253jtrPhmq8TVgsNPbKxq8dWkdlxtWSSbR
	 SRdNg9v80R1qruIGxf2Q1eCnJKlCp1oFyJvdsGet/pjW37mWnNUJipUPyXuHIKk0OkO0m
	 ZRZiBRZbfUBw+T5vSXt1O890v9ghjVFmeC6XGbpnkqHFVbbZe5wKfyVHizQFGLrM58pnV
	 M+b2vKA+9IRIqU0fFsFrgr3hJMq7wlkgYaXTOoz3ZveIYkL4MIyWRalpmgRH4kv61Fv/n
	 ZXZb5uIN+jP/35XPCwWPQPKge8elfGksK6RvsrTxyytPh1ObtwLA8ztkkuZrfP6N8pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436597;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Transfer-Encoding;
	bh=MZtH5JrKaTQKeMlL5zJqTKTCAtH8A6I5mp13eztp1IQ=;
	b=5XIjdE3hcmDk1EviBFgziRRrK2fpnANtwnIvTPnthGlpHv6Bx1u08xxu6Ke3daagBclv
	 rrfkOG1CJrZN+H05Q2FqabM5KbGohpvJ16t3fiASXTBNBB+6hMQvGgOZCvmvrxkTGH9hJ
	 sXahpfjrNA9qgeJItscZOZuY1wMjeanxqrhSWvAaKL99Ba5dbRho4laFTItJ2vpzCsXtj
	 o4tZM5ph5Kv9seyegPFTDYlzlzer/tAHfzfYpZfWF2ll8uaQvvtRDmxclOsdOU9DHt8xz
	 FXq1KjWBclen20BY5TZ5MxFvqe9sH60lDzi1/KsqgUZeB4Wi8Z+L27asw24FjkWPEqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QrL7jJTC;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A73606A326
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 15:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01A73606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QrL7jJTC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797436593;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MZtH5JrKaTQKeMlL5zJqTKTCAtH8A6I5mp13eztp1IQ=;
	b=QrL7jJTCObj3dTlHNAjey9/MNK19As3xLc+uwjFOCubVl8I1uA8p3X17WRDtgH87S8spj8
	Whs/t1juEmguK5GoW83/rQigYqstEsOhqT38WH3me97gfoGFaZePGlsDR9OC7huZeagAzB
	mzj87ijw7YHD9Edm+T5oy9UWAMuhsdg=
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com
 [74.125.224.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-168-yo3G75n-OmmosxmMdMpwNg-1; Wed, 16 Dec 2026 15:56:31 +0000
X-MC-Unique: yo3G75n-OmmosxmMdMpwNg-1
X-Mimecast-MFC-AGG-ID: yo3G75n-OmmosxmMdMpwNg_1797436591
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67dcb5f084cso416367d50.1
        for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 07:56:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436591; x=1798041391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MZtH5JrKaTQKeMlL5zJqTKTCAtH8A6I5mp13eztp1IQ=;
        b=LNYvpVO5fcT4CDgygaruwIPdd6ZE6zQ+0xrF2xbdEQFSu2F2VpeKyHkNfPCfmCbyco
         OT33R7traKcJk91z7GU5B1ejlhUU9G4S/sjo0a7luB8VFF8nIJaAskQO0S9IsglDK8DP
         ELW99MNOMTz4Jz9pLobShk3ugP1FzSL5ZEk1pt81E+WoyNN9UfLkRBMpQv3GjP0vf4Wk
         HnUiNHdqPDwWi/aJR28FshwTAMbNJZyUNV9BxOVGDn651wGur3upk5GbYJmRFaZ+SXqy
         +6uTjIljhjuFIY5yhn57EL7jxCCfSHlNS9nJrz6Uu+jDyqepZ7ekBnu1ZfjdZoRlmXvM
         GJkg==
X-Gm-Message-State: AB4q+uECHMr+mc1ZgpFG7gDjmsCXnlPzzLwtLUMCVMKF0jhLa3vynXJ8
	kCjj3OVB3TbtLfQh1eA6C3qTeRwfMQs4SRCFY768RW5L1CnPgrI2T1EvHHnXfJ84Lqbieu1GqKq
	Vp54ksSqSM5Od5LrrJW67NMieLbJ3kBaEWyvLkAkEB8pq3QIiVlt9S2auxVHlDD9a3gW2/ZYuCi
	ERnQ3l1UI26YkTJnSGdIH98x24hBMippntj0PLxdfsXzU=
X-Gm-Gg: AZFdTZeIgD9yjq2gP2mDbkgKLRo7XOuIgZ4U0lv4uujvRQX681U6vXPVGEb5CapQoo/
	31RGqwzjhUIxDhjYIj/OmurMGM8pU7dRtUnOqX35esO2WMO1g//kKdsoKwkgjypp8sQtshF2Dvs
	RHMfw44xv2GtGixKLu74Z4wAo3kpxj+opQtC5yDXbRJVxHiR+E+qylgnnmTn8Y8Kgd8qQ=
X-Received: by 2002:a05:690e:1209:b0:67d:e933:44b0 with SMTP id 956f58d0204a3-680a5a7f4ecmr779449d50.63.1797436590916;
        Wed, 16 Dec 2026 07:56:30 -0800 (PST)
X-Received: by 2002:a05:690e:1209:b0:67d:e933:44b0 with SMTP id
 956f58d0204a3-680a5a7f4ecmr779443d50.63.1797436590534; Wed, 16 Dec 2026
 07:56:30 -0800 (PST)
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209104707.5845-2-peter.hilber@oss.qualcomm.com> <CADSE00JCii2X4bwamtcN=0zPJKrMMeDJtQd281RxGU2MoXTQ2A@mail.gmail.com>
 <ayJrg_G_TRsI-N7P@QCOM-LDTZRie9bq.na.qualcomm.com>
In-Reply-To: <ayJrg_G_TRsI-N7P@QCOM-LDTZRie9bq.na.qualcomm.com>
From: Albert Esteve <aesteve@redhat.com>
Date: Wed, 16 Dec 2026 16:56:19 +0100
X-Gm-Features: Aa3M54re2626w0YplHQ89mzmfPMPG1XURhdLGTHfAvlrTzjspB-Gz5YydT4IQ20
Message-ID: <CADSE00LH_0hF7RidGQOjsvxoPp9V2yMsper6c9SUiFSeDhEo1w@mail.gmail.com>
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
X-Mimecast-MFC-PROC-ID: 1HRnPxa26U1LZ1GaHGdV5NSDfgWGyZ1M-8P86Lr-Kig_1797436591
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 4:38=E2=80=AFPM Peter Hilber
<peter.hilber@oss.qualcomm.com> wrote:
>
> On Tue, Dec 15, 2026 at 05:06:51PM +0100, Albert Esteve wrote:
> > On Wed, Dec 9, 2026 at 11:57=E2=80=AFAM Peter Hilber
> > <peter.hilber@oss.qualcomm.com> wrote:
> > >
> > > Reserve a single device ID for devices which are not defined by the
> > > Virtio specification, so that such devices do not use unassigned devi=
ce
> > > IDs and do not need a device ID reserved for each of them.
> > >
> > > The Linux DCP display driver series is planned as the first user of
> > > this device ID:
> > >
> > > https://lore.kernel.org/all/20261126-jshekhar-v3-dcp-v3-0-f1e9d750503=
9@oss.qualcomm.com/
> > >
> > > Suggested-by: Demi Marie Obenour <demiobenour@gmail.com>
> > > Signed-off-by: Peter Hilber <peter.hilber@oss.qualcomm.com>
> >
> > Reviewed-by: Albert Esteve <aesteve@redhat.com>
> >
> > Thanks!
> >
>
> Thanks for the review! Unfortunately, I think I will change the device
> name to "unspecified/experimental" in v2 as discussed in [1].
>
> [1] https://lore.kernel.org/virtio-comment/axqv2KtvudbbC5q9@QCOM-LDTZRie9=
bq.na.qualcomm.com/

Yeah, I saw the discussion after. Thanks for the heads up, I'll keep
an eye for v2 :)

>
