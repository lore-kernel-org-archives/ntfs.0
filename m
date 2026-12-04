Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345530;
	b=tSg0K/Azz4qshKgSFyHubFNRmF8fijmxpfbxNgoIMFXD6EWjKV3yaBL7ckwXcQa6WUZ9
	 +WkJ9GnxSkq7T8s8QvmykdLtK4AL3x4XSxuJxKjLw+wTClxVJQnaEU2Bsxr1nn+oc7GId
	 yRZYos4j7fNk6cRlB0pV5uh6xJJSViptKp9Oy3K+juYZxTv6QGY/n503zRWZpMcxAX/6M
	 OjFXpvBAvO1OxRBUxzKqIIl6PCfKPH4ghW9NUC46CxP+kIGg09V4VmOBLc7mDn8jDbo5V
	 +2kbUR0KoVlBpU2SaQ7AKJGR6MLCSimx2Y5AvJe08KnFubpza2Ia5hhpSaQTTc++Ufw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:From:To:Cc:Subject:X-Mailer:
	 References:In-Reply-To;
	bh=tjWPrLPLWxsoy5otV6wMQViJSUvhaaTDDTK7L7Cpr7g=;
	b=iuODVACvo/WTFKfoyYa5a4QfY2hVYVDNd/nEsmlDj19rOQG6eR18P4XWOgx9S+/kG1wx
	 AthkVOhlq8BefjoAnuVh62wj+w0r2OSRO1UiT59EqtNsKj7Pw/8hbC9hUMJP41GYh2u0T
	 RR/sJF2JD6EueFu6g66L04tCDUcy2zcn3ldpe48Ptm6V6ZEflNFE7YgRtNeI4W71GgBY8
	 MVKk4ZAVrf/pxW9c+7jIuAQoKQ2CoxzFxL7VBTz0+usW0vclKI73c7LP6MiU9eEiXSa6g
	 elEYtAuAuy7Ob6iMkb1+MDNb9nudSb4oAR7uB8rAWzyy2fA5C0GZJji601amnwUaFRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtal9FTn;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 066C6606A335
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 00:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 066C6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtal9FTn
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso3925075e9.1
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 16:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345528; x=1796950328; darn=lists.linux.dev;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tjWPrLPLWxsoy5otV6wMQViJSUvhaaTDDTK7L7Cpr7g=;
        b=mtal9FTnL86Rn/GwtPfVwqa+7u43NzaJKU6xF85qnsuiga6aTwGt4+O9005ixjJo5T
         4dJpN3f5aDFLQ5YOeE6osyhdEV3nWUNiqOFWkJM3fFmH6sTveJpXzLpp+lFAQKGRUhsK
         eJcGf+BTlCPViosClCvitr94+EdtMzFQTSjzEXC64RtduTSTOOHEfKLUbTmfs2UHygNg
         EvN/fyGUKvHVYgHjKQkVKIRE9E1TxpPkV1+lTTWtxRknYFznw7NA+LW4UNiwqvZO3/4X
         wtpxojpSQ8LlflaFprI6kPWnmj6m3yLYnCox1226vv9rhgce5AOPq17q/TZArRpwO806
         dP4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345528; x=1796950328;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tjWPrLPLWxsoy5otV6wMQViJSUvhaaTDDTK7L7Cpr7g=;
        b=08U37z8ljUUMRa/xEyoRWCOQ/fHSF95mnziunVqBgj/Q6J6J/7+rHYFV5WUdHk8L6L
         u+nEg4TfSsRDM0b9nTIpij1lYMXMkILj4lFTQ7KB1Wx3yBoeHLqA+Dvch0oGYgemY12P
         VpSh9Oa4/FB0jnw+Qiif/rtVYBu4rNHnrwWHlJvTuqGPEs1CRhvZf1dP5O4+8y5CuAlL
         LoLX4HXWqmmtEsDvMjv0PH1cY19kh99o4zaSAYgqRpm9/paReKv7nSOuR9ydkHs3y8OD
         LF+4uWIz49mZxnq1qbyX+XGNzEggOxV2a6Jrq361vHoFChp98oFONgk2yhCiucz3gcgP
         jzAw==
X-Forwarded-Encrypted: i=1; AL+hErHY2A0SDWvUhrpM6ku/Bv4Jih8226PEM57ssvPg3l+CePgGQvozF9t4vmNm+mRp6vH6tguK@lists.linux.dev
X-Gm-Message-State: APuU4Z9XbLMPby3/o1ohnqbF8xf87tobLDWhWQoIG0AL+lh7PKlpcIpw
	uiNkJZa+Y5nvezAY7uP1qz+xQzBhB9ot/N42+RTmOpT9AkidGeizNA2D
X-Gm-Gg: AZFdTZc2gd2bYmJzm/e2i+CfyjnaeEobE4QuK066EgWoWvbNjpcKKQpqGgzNMXD/KiF
	mZn6LBI9NojK/UqUrNpfulobJpb3q1ejXc0xh5G73Fx8s4yx8sO6wqV+xMKWGSXbqJYg2oHVdDM
	plPI43qnqI1gI2YJ/rFfV/ruNsXgQQ0QT1AJCDi6zgjFF9SRe4LBgSFuNXb6VlwRre0+lRBhUGn
	ow+zr8wQYCPqNIF3qBYgXeIXUpSxsKyRFHpVXxQHuK6NKiNcqZz5Bmqzv2iWm26QEIRkqfcEM6N
	yU0zDoGsEgU7OCn8g/G9nAO2BGsDZYz/7ibKJCaeysOcOF9cU+H3jm4jUSWK4o/ZZHpLD+mJAFX
	LXu94A3YkNXt09pqSNVVedjjRRY/2ObUkXD9l+UX+2fpEa154tWvUZ0j3XIGfY4MTTPYGj+RVUf
	3xrsXADGx0VBUGGfo0oC/xUcpBhQS4rD5z4gxumY7eGR4ruyB5W6gjvk4Y4S72vvYbHEOmhXSEr
	0sfevr+U8eB/mb1BsNLgC1YHG6pG520DKXlNvpJdEaNFY/L4ehnA1Wa1WiFpvCZJW0vqiG2elv8
	NcWeKABX2fUTbhhiHqry3KxZ5Q==
X-Received: by 2002:a05:600c:1d15:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bbeb8cf94cmr5843575e9.31.1796345528400;
        Thu, 03 Dec 2026 16:52:08 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm28793635e9.1.2026.12.03.16.52.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 16:52:07 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Fri, 04 Dec 2026 01:52:03 +0100
Message-Id: <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
From: "koraynilay" <koray.fra@gmail.com>
To: "koraynilay" <koray.fra@gmail.com>, "Amir Goldstein"
 <amir73il@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com>
 <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com>
 <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
 <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com>
 <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
 <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com>
In-Reply-To: <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com>

--717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 4, 2026 at 1:07 AM CET, koraynilay wrote:
> On Fri Dec 4, 2026 at 12:45 AM CET, Amir Goldstein wrote:
>> On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.com>=
 wrote:
...
>>
>> We are talking past each other.
>>
>> I didn't mean to remove any INFORMATION that you included in your
>> docs, I just proposed a compact format for the same exact
>> information that was in two bloated tables inside one compat
>> table, so I ask again: what information is missing in the table
>> format that I proposed?
>>
>>> >  | ``NOCOMP``       |   -   | RW  |  ....
>>
>> is a non converted old flag entry
>>
>>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
>>
>> is a readonly converted flag
>>
>>> >   | ``BTIME``          | MRW | -  | Birth time.
>>
>> a masks only flag
>>
>> What information does it not describe that you want another table or mor=
e
>> columns to describe?
>
> Ah, I'm sorry, yeah I understand now, that makes sense.
> Basically it's "concept" "xflag support" "flag support" and if someone
> wants to see the actual macros they can just grep the concept string and
> find both, right?

Updated: https://koraynilay.neocities.org/vfs-masks/fileattr

What do you think?

Thanks,
koraynilay

>> Thanks,
>> Amir.



--717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxIOswAKCRDmj22qf5IG
XBCIAQD5mbQZY3sAxv055Q7JBxvGGg6q+pZAyxbg37Rn1CQ6ewEAqyesgk/WcS8y
g+vBpo3ZWJqVI5WH3CGhroLJScoTqgk=
=bNwK
-----END PGP SIGNATURE-----

--717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff--
