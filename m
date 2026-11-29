Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990957;
	b=jJodtImb4vthVJKdbahq/NmRv/BJcA+Bv0LuHMeqc7eL/VfuJXjERPuhPZ098jvV19BB
	 /dle4dbnW3CI+2Gi6MP/VCvRYLdDjaBeNVJiWOa65WYjvuRphKiLeBqBl14Lj+hsfBO9n
	 GM041pWoDOZI41FT+J5sVuJYIvYfPu7CRs9G63WO81ddx2ITbC1zmppnOv8PuxhKYFCIJ
	 6aiy3Tto0agLYAn7/QJ59r/ysveFR8ZHQZEKdItFN+l/pKl/f7mCWO6T/1JP93yXkahMV
	 7eAjcmljWOB6vtgyHqpZ3ec24I+yvJkts4vH35ixyYORuEhHrXuAsi7ldSFjDj7UPEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
	b=UbXrt46vw/VehF0wy95v+bQfoB7OVaW9KUZwEakkm8Hxuf92cYV1I6BwkTFfpCpGMxSk
	 G4eFiUARp1P8mWjJtepoPCgIvQiGtW/lwL6dwtU26ExxgU86h7uHuVDKVnsO6Deyvx4yS
	 WuOJkmTqqT1yiwd7M16vUXaOw9eO/PQ3X35JRvQD2k9OSubs9yqHN/YNhn3kw7f3wbsnF
	 NuWeKaVVyHUUHmGwVjXlvvHCmsMUEOXwbXPfmCY1nFgbJhJkJeliOKqBMqhSV39Ve+wbv
	 +bNOB4F3eZvqKLs2jV0HK5nuewyg2PTFa5oPASVXhxduVGBRTmldBSSiK4r4cG0lJRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gywL+5T6;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02292606A32E
	for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 22:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02292606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gywL+5T6
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so8230168f8f.0
        for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 14:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795990955; x=1796595755; darn=lists.linux.dev;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
        b=gywL+5T6ieZD5KVC9tlG0RWiU9UfN2L2b+27nmWCz0oDQz2uofATxq7thH4KEmUbKJ
         VBGKDhqt2h94FueqtjVtcanrpebGx2497rgb99IxkZ4J5BOi4QxV6sPs6SpO283j2K/z
         JiZp3829yPUotO/c3/nMFjvDNhKQLL/u3WPXwfSjm944wi8mcKyRUGnAgmm0pWNoueGx
         QHeWzFfOBNtEjrEI2F2eZtRTICHfP5HkfVsGiNr5daHFqMrAGJVhZ83aXvzu7Zlsjxll
         tWD2YFa3XmzF2jMgeribAdeD7bY6tbl4gkLvVlU0NKcttGCMT1HgKxstOPUeEmGYrt4y
         QJtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795990955; x=1796595755;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
        b=I5FPlcSbgegy4DO739qW1TMrwM1PpKKKYVqIBYf8NcFIrlWoxNVhQ3hqD8oBOpNHH7
         h1q9rdQe9JS7mSM5WuBaxtG8tMv3kF/u812OnZe6VCpiKTT2eLAxNGMXPbtaqd/9gHI4
         IQFPgWFQo91lA7mUC14ZXHezJexMgkppONmK5QhoCgGUy3U9es5ZDdBZ6+SrRo4Z7cIb
         s62sA0jQxqowHnbGQTzJCtKPHsIMWfeJd/phcE0MIjQLG3J30g3yK0sFvzlfM5khB2+M
         ny0MoYY8Jfc2o1p5m0hvk+MRPNjoFMcSBehN6pswAzhZFTcCFTK1XFlrzDP8+kp5PhO5
         p0Hg==
X-Forwarded-Encrypted: i=1; AL+hErGLwPXGlWYw9p/UzTowe6I05yIVvgd32CbLPAvcRZB0TOTZffrsioTD+ACrhTdmFfbRxnro@lists.linux.dev
X-Gm-Message-State: APuU4Z9JgL9ySAq1G4Gb9NhokGH577mdvRTuRuZomB2QmZbDQelbMv62
	CO+SZBKMfhY/I+4x0V4YdFmvb72zMmSDNDqs3rsxRcJG0JR3CUQZUIEx
X-Gm-Gg: AZFdTZeqG8XmVns2MP7MKa5XkPDPCxM7USIAKmOGcNYsTGskLvkEUZwjTPr0au8ZaJ5
	m+vZCiO6uhPqEnJaC+eDDdRIykazg9Fgr2L+FQJoGAQItfUinvSt+W2WV0UBZotkLrHE82KRcdS
	YJApfJgYB5V/GWegmOSFtx3EP/o2i7zZFha2DegLxAcdntBpRi5oejjm7sIBZZRfFHyirwwBtUj
	LpkNZUPW9wJOBJj+WRO3XbHWgAhdCFCNbtdl0xDfLLdDgk5SjsmlfHp2J62Jl73oURVEm3E+sR2
	t8uBUZnGz1RDY+SDM2ugALlbHMIS0gkcpWaycNXBXkyGsCVddTp8+/tNLYMZ4LYqZ02tKyDaXZ0
	Y/QIxm0/HqHghD3XmeHDZZ8zkbha/S8dV9mrEB34qG7ncSV9ZVWmSvp+j1unC5gfvnlxvhm/ehh
	Zgbyj9+TItOyVdj+iSpLWAfdAaPQJcC+Ipyqyh2/UPYQWj1iMhKkygleUZS9VRw92gV6KmPn5ll
	LCKhkmaknmS4ObKfOJMSsVI052qvQmkzbnlCBBKN7af5uVJEacpA3aQDddeO2Vr+5Tbs7oM/XOc
	X8l3n6mL+j2m+NsAF2zdSAmLh9n75RLUcbZ1jXi6oYIQhbY=
X-Received: by 2002:a5d:5d10:0:b0:4a7:f82a:7f6d with SMTP id ffacd0b85a97d-4abaa9769demr66472767f8f.6.1795990955122;
        Sun, 29 Nov 2026 14:22:35 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm59213157f8f.30.2026.11.29.14.22.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 14:22:34 -0800 (PST)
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
 boundary=3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 23:22:30 +0100
Message-Id: <DN81NODDHO4S.UOA1QW8CH6AQ@gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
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
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>
In-Reply-To: <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>

--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8


> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 9a8de4190133..a5cbec020f16 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -64,7 +64,8 @@ struct file_kattr {
>  	/* selectors: */
>  	bool	flags_valid:1;
>  	bool	fsx_valid:1;
> -	bool	has_masks:1;
> +	bool	has_masks:1;	/* struct has valid masks (get, only out) */
My bad, this comment should be only /* struct has valid masks */, since
it should be true when the struct has masks, not only on get.
> +	bool	use_masks:1;	/* equivalent to AT_FILEATTR_MASKS but for in-kernel =
calls (set, only in) */
>  };
> =20
>  int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __u=
ser *ufa);



--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawylpgAKCRDmj22qf5IG
XJ7BAQDo/S+5K5L/ZtrxHQzfeFPlYRREfbbpOAYiHHjqKRmPtAEA+BHoa2iu4SYD
GQj9TCbhCh8CeNW24x8sbsE+At/d6QI=
=byti
-----END PGP SIGNATURE-----

--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f--
