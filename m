Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557578;
	b=sMVSLMIz0lqBwYnQGGwAht7tmJw4vtytkZA7TeB6XOzmyTHfqRY+O+y8G37wrYjEoNSe
	 qxWKkvVGg/tAtAkPMJY1Gy4RAEndm4u9s8bfRnqbP2amA+EkWMEJES6G5vJcKupI8MAgE
	 lvasXdfH0QxGOLnY+F74FE0gQIwDiwEXYq73tFW+IfY0SsubeyamDXGxsgBObzoFL7TWW
	 11K2gFGr+UUZ9/ZM6/gOq8JIDds4O+ovvXxA0jMusz4NZKMGTOjcdt3pEyiPR0QLZ9GFB
	 yL83Iwgo/R4J5LBHhXDt48Rv/rwMq8BvzvPXcPItFtsJHlJOU9PyoZtMm5O8uQ0VRaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557578;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=4pUk56aQPdjEPMk5ZBVLH7oCGpYaMHdn3nbmbZQAK3A=;
	b=ytnvfEI9p5kez+v3LZxTLn9mF7Efoi1VqsNA0geMOss7QQ2LuQ3AHobmttgwI9Vdjb1X
	 QCIdIHfqCHwzRB4Xa72HX5ujoWGcP6t/eCF8wgB5MazPD+ueh2VdAYH2/Uya3BVuBeM3t
	 LE0ZKMQequQvI2VV8zXNkK2oxki7+ohNlphSTvS2eWi3VBBle1IkFe3TUhqkh1tFSNIS4
	 wxzBMDqXyWBh7Ca7nhg8CkA0RqcxM3P2U+OzngCF15s2a+FgZ4YXUaBcYHirM5wpTdd5V
	 3GENI7X1DuiZfF9+RJBYIRiwouVh3LwX5y8BCC4DUSRsJl3pROpVQkTpsxjtnfUd76w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TACmCZhX;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37924606A31F
	for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 15:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37924606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TACmCZhX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798557577;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4pUk56aQPdjEPMk5ZBVLH7oCGpYaMHdn3nbmbZQAK3A=;
	b=TACmCZhXNww4en7nsn6A+WAwlvDNfB0CmS91zmCLtfel3dBEUEMBwVAikHw9mvVEL4eRjt
	PvnNYvNJ4dIo7wZPsxStwfs68NSng4BZYYPjjsoPOxc2Vjeu7vuyvkrgEHD7zUYaEsiD8y
	ZVcUrxj868+JQyMmi6WP1sWnjfJ68U4=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-594-6GKnA0aJNu-0ny4QxmFcKw-1; Tue, 29 Dec 2026 15:19:35 +0000
X-MC-Unique: 6GKnA0aJNu-0ny4QxmFcKw-1
X-Mimecast-MFC-AGG-ID: 6GKnA0aJNu-0ny4QxmFcKw_1798557574
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4effafc7e82so4381874f8f.0
        for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 07:19:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798557574; x=1799162374;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GKiWsIBQYxsCSoX1PnAiUqCZRnxFtubSJZrlR60G478=;
        b=nVTpRpKl1ZB+iR0BasSMkip0gPE3La0+DJw8ZRG3MM/xTqwt4klkpl7ohWP0HmWf6E
         gLq8WePxZFfh3pdtBqhW8cSm3MmLEdVGH6clBTQ/RUHmoH55/EzjMcHWcGjTpP5g4hwL
         AoFTHxCrmcjOhIrKvj/nJywDqB9PjLbmPQ0ZDtquodlLSE+9hQM36O5eeLE8PfugLRNO
         iOG0nTseGvjJVVGQrah6sYljby9+HrT7BGBugNXwK9i84MXEMHJnlJespiGKcYO8fjqD
         KNGxd9BrN5wre9uLa6wB2ugmNLYLBpvxSoD5NsWtnyLh6/MOcwkS7iSphWdhj+O/vcap
         J/Jw==
X-Gm-Message-State: AB4q+uEc/ijR5QEJUBuc1ZndRRW16Fg4V+nbw9bADJy9GuQL20ZveXKb
	yfoRMdjOhIq/3snJuGD8ImbgHscXQaTQK0IkeoC14L4I0Xx/dCCdxeOw6l4VRcZ5eOv0YiApJ1+
	mG4TGtxY8s/gFJcXwgsJNujBqdrDNdRKaBIEvdd9AeKyBcPxhgBwVqhrRG+e899UzUWhawutu5p
	ULMmk=
X-Gm-Gg: AZFdTZeCf9tyZxKKRwiE1bRHY/DyPpRQIVIZTeQUqDwfybJ++k63nDZVAAs72LbjSId
	YnBx3DBsdRosSJgffAk5wI5nR985Bobhm5ju0orvvCpNB1jhA+TIB6B7XEqsUUa3hE3cna1qCTN
	mHRk259lm9K3w92kwvVAqlHDEsoywCfld2inu1WQDs6C7r9ZaN0DfEJXykqEPfVuQE+QNa01l0A
	apFNxh3c7o/NSaiBSPcAWHRpohq+irREx9rkeAepdG1DTka6ri9NPTGXnKABh3l42Kl8mvuibsl
	c/GlXynl3YpOC6M9rT/Vk6k9vqzqGRz4sPJdhIjUE2cbKFhkQDZMXrDiP7fXzfwXZUgO2/XA650
	yqmu4EhEyfIXfetXQrRsIAL3DjJCZO0UFcpGbNAYF6Zmkm7W1d4oPFnpn
X-Received: by 2002:a5d:5c05:0:b0:4ef:6f5e:7bbc with SMTP id ffacd0b85a97d-4effbcc8530mr35901544f8f.28.1798557573874;
        Tue, 29 Dec 2026 07:19:33 -0800 (PST)
X-Received: by 2002:a5d:5c05:0:b0:4ef:6f5e:7bbc with SMTP id ffacd0b85a97d-4effbcc8530mr35901495f8f.28.1798557573341;
        Tue, 29 Dec 2026 07:19:33 -0800 (PST)
Received: from redhat.com ([37.168.149.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm60357544f8f.1.2026.12.29.07.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:19:32 -0800 (PST)
Date: Tue, 29 Dec 2026 16:19:26 +0100
From: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
To: Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>
Cc: virtio-comment@lists.linux.dev, Robin Cover <robin@oasis-open.org>,
	Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v4 01/12] LICENSE.md: convert html to proper MarkDown
Message-ID: <azPPfudwilqWFnYS@redhat.com>
References: <20261126194632.2429425-1-alex.bennee@linaro.org>
 <20261126194632.2429425-2-alex.bennee@linaro.org>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261126194632.2429425-2-alex.bennee@linaro.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5AshEQihtEr66CJ18vqPCI45d7iFZkOwoltSq__F12M_1798557574
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 07:46:21PM +0000, Alex Benn=E9e wrote:
> There is no point embedding HTML inside the markdown document. It just
> makes it messy to edit. The boilerplate text is maintained.
>=20
> Cc: Robin Cover <robin@oasis-open.org>
> Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
> Signed-off-by: Alex Benn=E9e <alex.bennee@linaro.org>
>=20
> ---
> v4
>   - fix broken link
> ---

Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>

>  LICENSE.md | 8 +++-----
>  1 file changed, 3 insertions(+), 5 deletions(-)
>=20
> diff --git a/LICENSE.md b/LICENSE.md
> index ef558ec..8078023 100644
> --- a/LICENSE.md
> +++ b/LICENSE.md
> @@ -1,7 +1,5 @@
> -<div>
> -<h2>License Terms</h2>
> +## License Terms
> =20
> -<p>Content in this GitHub code repository has been <a href=3D"https://ww=
w.oasis-open.org/policies-guidelines/ipr#def-contribution">contributed</a> =
by OASIS TC Members, and is governed by the OASIS policies, including the <=
a href=3D"https://www.oasis-open.org/policies-guidelines/ipr">Intellectual =
Property Rights (IPR) Policy</a>, the <a href=3D"https://www.oasis-open.org=
/policies-guidelines/tc-process">Technical Committee (TC) Process</a>, <a h=
ref=3D"https://www.oasis-open.org/policies-guidelines/bylaws">Bylaws</a>, a=
nd the Technical Committee's choice of <a href=3D"https://www.oasis-open.or=
g/policies-guidelines/ipr#def-ipr-mode">IPR Mode</a> (<i>viz</i>, <a href=
=3D"https://www.oasis-open.org/policies-guidelines/ipr#Non-Assertion-Mode">=
Non-Assertion Mode</a>), including any applicable <a href=3D"https://www.oa=
sis-open.org/committees/virtio/ipr.php">declarations</a>. Feedback from non=
-TC members, if any, is governed by the terms of the <a href=3D"https://www=
.oasis-open.org/policies-guidelines/ipr#appendixa">OASIS Feedback License</=
a>.</p>
> +Content in this GitHub code repository has been [contributed](https://ww=
w.oasis-open.org/policies-guidelines/ipr#def-contribution) by OASIS TC Memb=
ers, and is governed by the OASIS policies, including the [Intellectual Pro=
perty Rights (IPR) Policy](https://www.oasis-open.org/policies-guidelines/i=
pr), the [Technical Committee (TC) Process](https://www.oasis-open.org/poli=
cies-guidelines/tc-process), [Bylaws](https://www.oasis-open.org/policies-g=
uidelines/bylaws), and the Technical Committee's choice of [IPR Mode](https=
://www.oasis-open.org/policies-guidelines/ipr#def-ipr-mode) (_viz_, [Non-As=
sertion Mode](https://www.oasis-open.org/policies-guidelines/ipr#Non-Assert=
ion-Mode)), including any applicable [declarations](https://www.oasis-open.=
org/committees/virtio/ipr.php). Feedback from non-TC members, if any, is go=
verned by the terms of the [OASIS Feedback License](https://www.oasis-open.=
org/policies-guidelines/ipr#appendixa).
> =20
> -<p>Description of this repository is presented in the <a href=3D"https:/=
/github.com/oasis-tcs/virtio-spec/blob/master/README.md">README</a> file, a=
nd guidelines for contribution/participation are given in the <a href=3D"ht=
tps://github.com/oasis-tcs/virtio-spec/blob/master/CONTRIBUTING.md">CONTRIB=
UTING</a> file.</p>
> -</div>
> +Description of this repository is presented in the [README](https://gith=
ub.com/oasis-tcs/virtio-spec/blob/master/README.md) file, and guidelines fo=
r contribution/participation are given in the [CONTRIBUTING](https://github=
.com/oasis-tcs/virtio-spec/blob/master/CONTRIBUTING.md) file.
> --=20
> 2.47.3
>=20
>=20
