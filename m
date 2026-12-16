Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441411;
	b=Xkdy08anKtQhNw/pksLefKnePhpv728K7F/VJxHwANd8NQQ6UJbLcId2PDfIQsY2nIkb
	 Y5Vnoa6il+OTpc3NjH6o+JJcqd+Kh5mvfPlOuVBEjqvemvzrvHUPXcjS5thw9aVa+Vq2R
	 Sy3AF44b/qY92oAMhZgqIXs0VY2D/OP0DJMA2Wai7LwwaIsXLsbRCz7pHSasSW4B/rjmi
	 e4RU6frcUHCA2OhgVT3EPiU0QrLuuyR986KMRQvl3QgjorMywmbSLqYEp2AFiY7BP+T+N
	 3eU9wVC60+P9QdCjVIdWjPs6q3B0cmmbHxUIDwW/B9Hh8lFt1SKY9xHwk7Nd/HFaOzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type;
	bh=NYMmEofPxrvI6u7s541PGUmkcKHjPhdkIMqb9WQSooA=;
	b=H298PAats+8tPggOuGPEaU2zijAxM+EXfTEXTf/sp1/5QJKRErxb5IvXVodVzeq/aZhp
	 j1K56NEHJ30qJYlpe6kkveR2D4UmjIEj9UNdS5FNa1mKYGatHKjyluCzX92N/N/at3kKn
	 2MGT3WVvzM+/Dw7Qx6ZIFTZghGyKCMsnoBt7IM3oNZqE1c1WVHdC9Sn+50tEY+0LaugeX
	 oVZQ1tDrAHJV8mr1402VM+33JeBKEbFYBhpJFma6tT3z/iSlhhQsr3gP6lCSMd9WKlwtw
	 Cf4RzCx2hPFJ6GxcMsGQNdLTihH6viM9EQwhKihzRsnk3COSt6F0zF0avvaq+G2lciA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ga+XlbJn;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 965AC606A326
	for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 17:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 965AC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ga+XlbJn
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-68025ff7ea2so2121184d50.2
        for <virtio-comment@lists.linux.dev>; Wed, 16 Dec 2026 09:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797441409; x=1798046209; darn=lists.linux.dev;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NYMmEofPxrvI6u7s541PGUmkcKHjPhdkIMqb9WQSooA=;
        b=ga+XlbJnFh5FrdbLwst+kXkhhIwnS75Wp8twaJA+PJ0QgTm560NHP0Kkb38MUMtV1Z
         c5/oYb+gUdSy6yDYYE6erx8N9+6L4rhU+LdV2QFGyWnaWb0YsTZP8nUKjQs+ucH4sHVl
         ep5zvbPCWRGPCOvLEEgZxNg1Qdp5YVYIejH3sIBGthTYVauzrV8IRwjsiTMuXgOZZBeF
         B6RvrL5U15scY9EPrDv0b3Jw9CwmEH+im0Uem34lS+wDkUrVJBpyhy3vfOAFaxCMOoJ7
         gXJNtXq76jt/vsbZSKSBbK+OC1hULobjnZeK/xdj1WJvoEfWOA48MrKxCgjVC+RBleKE
         pGuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441409; x=1798046209;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYMmEofPxrvI6u7s541PGUmkcKHjPhdkIMqb9WQSooA=;
        b=1ExK3t55HwkWfOqqg89IJMlZNe0hUrYJcV89yEZQ6wfLXHwpcJmk4YpieaUjraNb+b
         f+9n+nVr/+TxwFwHIHyjFfS/PUwMt3x91fdPfLPa/Nzn1obV0i/2hihOS3u1mjYA4m1C
         PwPoB0tojXzga3HYfS4B8PVkLIqtOwKpDqa2wRsOtczt8oEy2Y2P0ERTsKd2GVih7OWw
         +wEGzGVRpgqxSwrEJOb+79h20LAjFBA/zyXlMZGM+wwdioU1dRF3PnbZ6dwkI7ypXiL1
         5i6e7h0lnowvl/TyiGe6ZPCxnhughT08samNvEKMteOgNxRz1th5GKz9BjkyGTTZFGai
         QK5A==
X-Forwarded-Encrypted: i=1; AL+hErGwFHWqTDbZushDXlhgRJZ+O++otJm+okfp0sPvLg94CZlLGzbtNaMfdkagQTdjOmrJSP8oe+H8b1sFwMQyBg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGNbO7Fk3K16F784B6jvOqsf3nKHwSed7lkYJIMj/GHLdk+C1/l
	jEW/waxnCxIN1UKxCHxVvNLuCekK/ClUWTIIIa7/lDzfbZk8ZUhgLT3o
X-Gm-Gg: AZFdTZemqFa2ULPyaaIxPhvUtCf9wDyMlg7tT5FrbSNh5z5qVruyiC3l1MAPKizok5k
	oPPodEO1nIWnJSWFXBY82jFM4TeSz4UASVblLYrAUdUjMRCZvH7AgYX4xqTF8madnthECm//4t7
	VOt7aOSkU3lfBcQOpwDEIYP14sByRC1Wvf5WrxuDXNReIVIm9G5UoINdxUf9aOXChXAitobb7ma
	C9DDReeB9RjiZk/bP2JXHt4EXAeOrTcvwiB7LwlYmV71YC1RASsDS7QYUL2YWtKXa2kCoPpbVkn
	llkkghYkrRAnFpKFA8GepduRSsM6HCMlxZCPhXJGtROCytCsDShJs+NNVDYJ2ArXHK3jcnVB/4F
	Q0GIBHB39bWHiKwTfD4+6FdrQjoQ5FHriUCDX0k1mAn/OVIO3wp62VfK9t6IpuhNQAEFMFK969d
	pFE819d3OrJ4sAUp0YXmypzo1lBdXNvvGUhdGfHqHDT9BO+mB2oCkGBbQfMnRUcUKtU1xP8efUS
	w2WS8S3Kjx0I8SshBtjA5i0tWCBwet6wpOyRulCbalvS5hiBlxTHPjao60ZXCJIG1QsX9z/3f4b
	xjEZ2ZajoxiRB0D4s9k4nA89b3B3wE3d2MZ5Eg2Vo7HrXIpkmclupqA=
X-Received: by 2002:a53:9012:0:b0:67f:fe59:b4f with SMTP id 956f58d0204a3-680a4510395mr940877d50.142.1797441409294;
        Wed, 16 Dec 2026 09:16:49 -0800 (PST)
Received: from [10.138.10.6] ([149.102.242.31])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680953823bfsm2184923d50.13.2026.12.16.09.16.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 09:16:47 -0800 (PST)
Message-ID: <d7e88089-ff45-4ffa-8bea-c4b3ffd5c91c@gmail.com>
Date: Wed, 16 Dec 2026 12:16:43 -0500
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] Add vendor-specific device
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Peter Hilber <peter.hilber@oss.qualcomm.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, virtio-comment@lists.linux.dev,
 "Michael S . Tsirkin" <mst@redhat.com>, Cornelia Huck <cohuck@redhat.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 Parav Pandit <parav@nvidia.com>, Matti Moell <matti.moell@oss.qualcomm.com>,
 Jan Kiszka <jan.kiszka@siemens.com>,
 Trilok Soni <trilok.soni@oss.qualcomm.com>,
 Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209211224.GB82825@shajnocz.csb>
 <axp6HoPmvBaWgfHc@QCOM-LDTZRie9bq.na.qualcomm.com>
 <20261211213841.GA813336@shajnocz.csb>
 <ayJjOYF0QyWtAF4q@QCOM-LDTZRie9bq.na.qualcomm.com>
 <CAO9ioeXyvMjK76PUx1pUs99AXYANFD9nxKy4oVVM5js6a5ym4g@mail.gmail.com>
Content-Language: en-US
From: Demi Marie Obenour <demiobenour@gmail.com>
Autocrypt: addr=demiobenour@gmail.com; keydata=
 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
 +MYSfkEjBz0E8CLOcAw7JIwAaeBT
In-Reply-To: <CAO9ioeXyvMjK76PUx1pUs99AXYANFD9nxKy4oVVM5js6a5ym4g@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------oNTkSqOMuG9UFDDefPUUFJ8g"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------oNTkSqOMuG9UFDDefPUUFJ8g
Content-Type: multipart/mixed; boundary="------------89vu0OrjXBpkqIEa90uus0Wv";
 protected-headers="v1"; hp="clear"
Message-ID: <d7e88089-ff45-4ffa-8bea-c4b3ffd5c91c@gmail.com>
Date: Wed, 16 Dec 2026 12:16:43 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] Add vendor-specific device
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Peter Hilber <peter.hilber@oss.qualcomm.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, virtio-comment@lists.linux.dev,
 "Michael S . Tsirkin" <mst@redhat.com>, Cornelia Huck <cohuck@redhat.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 Parav Pandit <parav@nvidia.com>, Matti Moell <matti.moell@oss.qualcomm.com>,
 Jan Kiszka <jan.kiszka@siemens.com>,
 Trilok Soni <trilok.soni@oss.qualcomm.com>,
 Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
References: <20261209104707.5845-1-peter.hilber@oss.qualcomm.com>
 <20261209211224.GB82825@shajnocz.csb>
 <axp6HoPmvBaWgfHc@QCOM-LDTZRie9bq.na.qualcomm.com>
 <20261211213841.GA813336@shajnocz.csb>
 <ayJjOYF0QyWtAF4q@QCOM-LDTZRie9bq.na.qualcomm.com>
 <CAO9ioeXyvMjK76PUx1pUs99AXYANFD9nxKy4oVVM5js6a5ym4g@mail.gmail.com>
Content-Language: en-US
From: Demi Marie Obenour <demiobenour@gmail.com>
Autocrypt: addr=demiobenour@gmail.com; keydata=
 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
 +MYSfkEjBz0E8CLOcAw7JIwAaeBT
In-Reply-To: <CAO9ioeXyvMjK76PUx1pUs99AXYANFD9nxKy4oVVM5js6a5ym4g@mail.gmail.com>

--------------89vu0OrjXBpkqIEa90uus0Wv
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/16/26 10:44 AM, Dmitry Baryshkov wrote:
> On Wed, 16 Dec 2026 at 17:40, Peter Hilber
> <peter.hilber@oss.qualcomm.com> wrote:
>>
>> On Fri, Dec 11, 2026 at 04:38:41PM -0500, Stefan Hajnoczi wrote:
>>> On Fri, Dec 11, 2026 at 10:06:32PM +0100, Peter Hilber wrote:
>>>> On Wed, Dec 09, 2026 at 04:12:24PM -0500, Stefan Hajnoczi wrote:
>>>>> On Wed, Dec 09, 2026 at 11:47:05AM +0100, Peter Hilber wrote:
>>>>> I'm not against the approach in this patch, but it's a middle groun=
d
>>>>> between the an in-band identification mechanism and a completely
>>>>> out-of-band approach, so it would be helpful if you could explain w=
hy
>>>>> the approach in this patch should be chosen.
>>>>>
>>>>
>>>> The original intent was to keep open the possibility of using a UUID=
 in
>>>> the configuration space for identification. But as written above, I
>>>> think it might be more acceptable to use only existing in-band
>>>> information, the Subsystem Vendor ID.
>>>
>>> I'm glad you're investigating in-band options. That is where I hope t=
his
>>> will land. IMO the advantage of in-band identification is that it
>>> eliminates the risk of problems when multiple vendor-specific devices=

>>> have their own probing mechanisms, which may not play well with each
>>> other. It would be nice to have a standardized way of doing that.
>>>
>>> Stefan
>>>
>>
>> I can add requirements on exposing and matching the Subsystem Vendor I=
D
>> for the MMIO and PCI transports (where the ID exists), assuming that i=
s
>> not considered too prescriptive on the "platform specific" behavior.
>=20
> This would mean that here can be only one "custom" device per each
> PCI-ID Vendor. I think that might be too tight.
>=20
> If we are going to define a "vendor" / "underspecified" /
> "experimental' / etc. device, please, let's define a useful extension
> mechanism straight from the beginning. The UUIDs sounds like like a
> "least evil" compromise.
I=E2=80=99m not a fan of in-band signalling.  I come from a background (Q=
ubes
OS) where untrusted devices are par for the course.  In-band signalling
is spoofable, so it makes dealing with bad devices much harder.
Out-of-band signalling is not spoofable.

This isn=E2=80=99t much of an issue for virtual devices, where either the=
y
are all trusted or none are, but it is a potential issue for physical
hardware due to issues like =E2=80=9Cboomerang=E2=80=9D attacks (VM compr=
omises
device assigned to it, which then compromises the host after reboot).
--=20
Sincerely,
Demi Marie Obenour (she/her/hers)

--------------89vu0OrjXBpkqIEa90uus0Wv--

--------------oNTkSqOMuG9UFDDefPUUFJ8g
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEopQtqVJW1aeuo9/sszaHOrMp8lMFAmsix3wACgkQszaHOrMp
8lMaGxAApmfjaU0ALrZNACHlniIwPEllw1R9xqjRFdriR1eJMqjqKPkUWlBUkpL9
YgbMivL47CMITJrqdXdWWIAuMHBQ4ODUm7t9tYMmm9Le1ZeRLp3wrH7Cst9DoU4d
XSLcxz147qgNv2wBJzFoaMYlMSqrcbskocnO07mrtsebGbEr4U2ZNse7VKFdq3kv
3V0B2k6SaCVmrHUmpVufUyK/tjzYpYfrP8JsSqbAJlqdZpYVjOvnnRhjJ3v/cdg/
nIs46BKgfQv69TMSJ3XKtggNUoLHcR/7J2VRMoVX+D2j0ftKrK226e+2B5bdT9KG
YR8lNRybIld682k8Pus74MnQPQFIv5KXhrUfR4taniw6O+l9ziN1n6F8/igLDj+/
FJq11I7LSjpEC1LMTegHB39geEJAewjArBaDGPw2fMcfHQzG4R+y4Rx64NmVWBls
GM9PE5va0F23d7l+bcyd+qrRMwkNSrvFtN4IYQtUamM/8C2rTrznqejZc4Hbmsjv
HrcF5HCPHgaP3IChYJrwJYUXflPFtiqjouruAMqM6Gbm2kWzJynJ8V5SDaM6S3J3
slU7M5yrZx54eZqnlPf92z3NuoHxYFuAVyMWoVM1YTfLWxqUtJLnPCWepOnQxYk+
+6j+MYDph6ujVC359l/1l1k8pyFC1qzPgcd7MHzFoLYeeBgFk3w=
=DYzK
-----END PGP SIGNATURE-----

--------------oNTkSqOMuG9UFDDefPUUFJ8g--
