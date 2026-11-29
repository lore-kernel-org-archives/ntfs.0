Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920461;
	b=rziOs+CmxA7nW4nQ4aqSRzNRoKNxBuKVo2CP9jfOjbEmcbFbhE5aH2e2m2LM2UsD/+ms
	 AOXsxeU7kF6H+Ft1Nykulg3z/FEbo8NwcWKkSdAu5n6VVDIuVEO+2NDmWoKpGemRXBhl5
	 aiKMbDX2DTmtr/5GeY1AE1CCK3Fl+Y5JKpbqn48ZMI9RoJA1+nnJ8qZ8nvqHaXN6Fsm1y
	 beJchRCQyqNl8Y9upPBIm3h+lRPHN0PMUvJKEert4Q69BNYIK0rcLMpTcf233Gx+gNXF9
	 8jRND6kod+24fxLjvuoG/bA2kRM6Qhu0L03eaF+NwulXRXDOLiAHcsP4CU6jWSX4YXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
	b=3MUxpNwkp4B1mIsyL2dm7Q7pLMdjgtgtdwXMZ3SMUerJVHnTt4oQo7Phd9uSL5QI+jHY
	 y2g/3WoO93A58tLegP84fj7hik0H2pv1U3wX7sbY5QbwDglDaZyQWyFQSvizBG7Pc0QRN
	 2I6ezb++9V0JxjVzA4itIxaVvz3qcPsVBomGq3z1q4wqtTeypbOnu91YOty6GhWdzu0/z
	 t+PJcgd6VJt1Ix+TBD7SJLebTzAH2ilsiu3NXc8oIyf6N8Tlxp0xKQOM7F53aOL63bpAW
	 5oHNChIeJLXCY4LHf2eRaUmrwDMo+XJpLC7D03nTwvtdS6HyCgktjojZWkAnOlNrGVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZHHfPhA;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12118606A327
	for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 02:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12118606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZHHfPhA
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so8445232f8f.1
        for <ntfs@lists.linux.dev>; Sat, 28 Nov 2026 18:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920459; x=1796525259; darn=lists.linux.dev;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
        b=AZHHfPhAOskJsaMpxlh/2se7g28HJQZGB1go/7wa3mU+iibzPS0QuDrQJctqOQwiLj
         v3RyPEeYy/PizR5M8dKUZIZ3TFIbsTJ2F7fnW5ZpEGYAefSnr4QLjCHGdu0GmPuljMHo
         vPCll2Q8/694nRvkjRULGKELKTWlY6lQJgjiZs7pbDOEnW7FNeotpd5hHTYkAoqVMNyl
         VemasTF2TUWdgFxny+wdowJi4ooijdVf3+cGjVwnjkX87aQF0FrMnm4e8lkQd/P5OH0y
         UsL94VrqsXZY5xNEYVG8ysNozdbbAXIm/YHIuWl0xLpTW2/VvZ4TNkG6LPzPcp8QY+6T
         z8kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920459; x=1796525259;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
        b=bg6j0VEBZLRIBYP81wfY+R7OX5DIgUdvgnf3aHPKXo05odppxSQkOmLI0KvDhU6t8e
         WoTCfPuLrWjbWoAV4uOkUnexji6V088X2k/AIMZj+d4JErL6eFSqKm2W5zSO3RUvghAr
         AyowJPtCh59RohoQjM6WdWO7f/Wo9xpgRzT7SdVx8aZ1B2wgSxKt9pdDXo/UW8m5rLsf
         eO7I9ABm5IkiFrPshxtJkhNNwkfC9Pxzq2gfcpsQa2V71Bbso+tW/kYL/G60xB6jXvR8
         5io+ShsqYs7zRbAUMrTntTy40vGvFpH991QTi5ElrIXwfXXEPEPGkm4MYF6XE5ZCuFMx
         zxFg==
X-Forwarded-Encrypted: i=1; AL+hErGtyyDh/uhkrYAjI4Ntr5drMn0rmZ19NGzzkh09R7Yp9zOxNtIafdgNZfJNRYan4JWaonZG@lists.linux.dev
X-Gm-Message-State: APuU4Z/4AKh2CMZXQcXVehxycWiYvbEbV4wzy8dldtAiG19WV14XucI/
	jIV/xyVd7GkN5gWM5UnYSda5EfXjPtMWNw2dkTKYx40IBN25NlyRPR3D
X-Gm-Gg: AZFdTZcjA510fUikrZdSp/h+g/XZtcfCB64JdgXn0sovVSRB9dEW/KHgOLmwcFMuoqW
	D0Veru49XLUpZWlyVFYjFwz8DEwSl1HvfnyR0Zc3T0lsG/9LdzpWicbg42A8ZOrktA6if7nGAoa
	s9B7EB+hozDXKDSW32id9T48WeJFw8USlcxnCnuOI0rTTTOKgP0bpjlDVOU2AyOStJ6hJn5bJyW
	q2CS01bXCdCkwRe7wEE8m7MHHXU3AWutWVbkE4PR2p7mJjCkfnd+phTlIpvc5LLzqyLjtuTJdm4
	RP4JdgDHOX3LVoMACHr2MYJbmtiBR+RafHTUtH0QZ+02Q017Pajl0EmToeO1egPfiZ71lrXQLGb
	wull7tiY8XAQYcxcU3JlUUSYNZw+HHqqbvdE2eYzpBNyLDI6Nv7CavvF+vzpLEAMXHTKZ2IFN6P
	Yr/ea5c5b1K1m6RljjPBvJ8Tdok8wbT8JSZnsQ0YMLQdWtnTRxlOV8dZvMDuyLectHUdATkQ6td
	/NZS4LodUkwVZdTY/yyPxNWipAm/bSFIpx1LmKIBFCGuBRijDGKhUcahtdjTyXjr7RG6QTrzXAA
	Hh6Qi3brjvov/XTldSsT5vtlsQVtfdMN8qdUttYWbBSqW7/EhmxeaXKWWBCfWWlUwJZvwl1/Onu
	aADI=
X-Received: by 2002:a05:6000:188b:b0:4af:e519:cce8 with SMTP id ffacd0b85a97d-4afe519cf4fmr48254184f8f.34.1795920459360;
        Sat, 28 Nov 2026 18:47:39 -0800 (PST)
Received: from localhost (93-38-122-106.ip70.fastwebnet.it. [93.38.122.106])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm64385658f8f.14.2026.11.28.18.47.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 18:47:38 -0800 (PST)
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
 boundary=2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 03:47:30 +0100
Message-Id: <DN7CO169EDVY.1EYSF07L5VNGK@gmail.com>
Subject: Re: [PATCH v3 0/5] Add f*_xflags_{rw,ro}_mask flags to the fileattr
 API
From: "koraynilay" <koray.fra@gmail.com>
To: "koraynilay" <koray.fra@gmail.com>, "Namjae Jeon"
 <linkinjeon@kernel.org>, "Hyunchul Lee" <hyc.lee@gmail.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Eric Biggers" <ebiggers@kernel.org>, "Theodore Y
 . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>
Cc: "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, "Chuck Lever" <cel@kernel.org>, "Jeff Layton"
 <jlayton@kernel.org>, "Jan Kara" <jack@suse.cz>, "Alexander Aring"
 <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-1-koray.fra@gmail.com>

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

...
> [4]: https://koraynilay.neocities.org/linuxdocs/fileattr

And of course I had to forget something.

https://koraynilay.neocities.org/vfs-masks/fileattr
				 ^^^^^^^^^ correct link for [4].

> [5]: https://koraynilay.neocities.org/vfs-masks/overlayfs-fileattr-bugs
...

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawuSQgAKCRDmj22qf5IG
XGkRAPsEQIKTw9jQMSOJEVyq+lWPDBymiyIaGRxCy4XCrSCNhAEA6qucYhcj65pp
AV+gigiVTqiLvrc72bQitX3xl08o9AQ=
=/3QR
-----END PGP SIGNATURE-----

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44--
