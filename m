Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759647;
	b=s5WuFNc1AW4ycohVi0Fn/tHcbvIYN3ROz6et7FutrgdTbGlddr+vjmEBGh2EZPUfnzG0
	 ubR4F8AYJhCzi4KXqyLXZqb6uAL9PRNakmmzINg1R1/9sz3MWxnawzCCSizqflHDjZJX9
	 jZynLjCe6SMATqB6HOh16krN/qOca5oNCKPaUMBIpvtE/S1NuvYCFNV1+0KVG5QXOIh9z
	 DIp6yfagd2DyW2TZUjapvVrObNAzTZBXrG5LMY7RnQk55hzjx/+b5fDF4ljo7tHiwBWVT
	 dCwSkaB93VTsk5SU5NuENcnN3CNnlWaVmto/0nye+jC1COrUlkUeBLoEvLwHLc0vzyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
	b=4Aees6FWx4qC7y0wrv6kLZjBFuHZsGqbrTPZFbHUX0xghuKJMNZnQo9gKaLFHB3pjB5R
	 pk1v9BdFP4jG4DZ+1ZxAZUkMiDAJQ+mS/4JmnVtGQmvLbnPrjZ98H+APj4SjUTFPgO9s5
	 xyV1fNkE785hKLfBrI52bx/064nbRWOA4RHrKCH9zCqAKEK+P4k7EpICbktF+on1ZHVev
	 S+cE2tKS1hNFZTO7b3W2af3JPxsgCj5Z6YlLobYp96OtpxwiZNaeV4WDst1nWKJTBOugI
	 gQbKAChou/psNl6wVz2X49xowW9FM1ozNwKwml2QvHMtxt4SUs9ziOZfdXEeTMdq/YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSp4WCs3;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F875606A32F
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 19:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F875606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSp4WCs3
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso961145e9.3
        for <ntfs@lists.linux.dev>; Tue, 08 Dec 2026 11:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759646; x=1797364446; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
        b=DSp4WCs3O1Q7AYiN/zWze9rC18HnkrpPTxEollJuXXEyDK/+Vpr09AX09vhfK4nypX
         Q4KkHwaX306vMZTU30bp30gvVPUlrr84cxUmhOyttRIzj7Nu3BLzHxZC6Emwd5yfkYRT
         Pl9MJiERJ+WzQD9F9HgzUZJDsoxLhRJ8kkxrgr8+QSti0qQ8Ovu8r++CTBxFZS8Y5aM6
         tbunSPjiEp0dlB5OdrVjwV74BjD6oS3oCNbwghEvYt8fLPRw0UdFjZCV/O49aZ3D6w0w
         g3+1z92tvfyQfWsNxc/HbhsBlEfFFtQKhC+UMAD6sz2WRhqgG0eM6qrRG370WYvsBrE0
         rICQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759646; x=1797364446;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
        b=TA0+hfMDu8awdbEykJDiBy62PsRuysAqtiqwTDYzBtTk4PWMEa1EqTVXcvhPJzFo4B
         8HRXVR4QOAkzT15cXhve7bm3Mu3doRO8fX+Jggy5OGmkk/CLYrt6v3fDvzQhXVM2PUkq
         dT3i+ZQqfvDT3HaD8mzPwpUFINfmvDCOGijadQSr88Ytvo5+zmXqJplOKcNrH/bd/Qxw
         4+ff2M0h9bzqS4QqL+M/JIsd+RN3S7G/leh/K2Z+3OpF0s33mKpxPsJRV0ISqPHGf4H2
         RVVHo/6EqUiBuY3WLBlHgX+IhjsCR39LuzDhyrU8/UghZAav7ZZCk5e1l2nqRMowBfpA
         YCAw==
X-Forwarded-Encrypted: i=1; AL+hErFGY3P7QCqsUNE5geOFEmecVnQmTPa0GAafotpjP36qXHYCrv0CRfSRRYPP6/bH/7JXg2vu@lists.linux.dev
X-Gm-Message-State: APuU4Z/yQ6zCrLKTHcvFc+1dDinUu0ckT5rsQohvFV96RKhnUmGGZ9Zg
	TVl1cNpBlYZkfsdE3Xs7lLSxMURpodWc0WtHwHihL8iYVkpB3AF4z+wJ
X-Gm-Gg: AZFdTZfDIir6qJCaVD1BG/wfhkNOaZ2bWnj+YBSNtLaTFJTXCl/oSLTozjV520fmplT
	eqiviZveR3/o6TA2AxSJLfpN9nvmF+8vjbkI8Z6ML66vKW78+iwwZ03TZA97jJRn6IZfNCH0zTK
	mp7ReUybRX1BlB7RGNl0mavIH7knRg7sEp4IP+XH7YslUeykttyICvUQLDnFk3s/pUqwmXtPdqe
	a+fFI1iRpmjeba93QI0clxfN1V5d/pOTwOXepZ82AlP/VikEGv9e2SKOYJ5KWDhcUNO+Junaejr
	XYojXmRzjiJd2LN35si8+JzvzPAWgFqQuckvLly/2oIERMIwQ8BmCh5wppfx/r8JF9g9VQr3PYv
	ZAePAzh7+4/ysr8/n2Mc2drwn6AOjyyOuXZlqYxc2np2iNycnmerJS/vcpURGPhpPqMAPEA33cZ
	MW/VkMql58xYxjN1gbR1TAqD25lXIsX+VDz7FecSejBOzpbCJQG4ouDvzKxsYJ9FEjJGaSF1KL8
	PbrYqF8twrIRxfciGuOPnPZNn6MwD2KZTN/yge3KjylsDswS6s/1a0lSFyNrwYekqCS5VTINr39
	WpL5HDrPTEkhgReMsHvxfHWsVQ==
X-Received: by 2002:a05:600c:3489:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bc0ecc5628mr7053525e9.2.1796759645540;
        Tue, 08 Dec 2026 11:54:05 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm870728f8f.19.2026.12.08.11.54.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:54:04 -0800 (PST)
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
 boundary=2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Tue, 08 Dec 2026 20:54:01 +0100
Message-Id: <DNFM4W2RM276.UN05XYTP6XMG@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Theodore Y .
 Ts'o" <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Alexander Viro"
 <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan
 Kara" <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J
 . Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi"
 <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, "Lauri
 Gates" <lauri.gates@gmail.com>, "Christoph Hellwig" <hch@infradead.org>,
 "Dave Chinner" <dgc@kernel.org>, <linux-btrfs@vger.kernel.org>,
 <linux-xfs@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <ntfs@lists.linux.dev>,
 <linux-nfs@vger.kernel.org>, <linux-api@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from
 FS_COMPR_FL/FS_ENCRYPT_FL
From: "koraynilay" <koray.fra@gmail.com>
To: "Eric Biggers" <ebiggers@kernel.org>, "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-4-koray.fra@gmail.com>
 <20261207213003.GF1010416@google.com>
In-Reply-To: <20261207213003.GF1010416@google.com>

--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Dec 7, 2026 at 10:30 PM CET, Eric Biggers wrote:
> On Sun, Nov 29, 2026 at 03:42:31AM +0100, koraynilay wrote:
>> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
>> _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Do we really need yet another way to request the same information?  To
> check whether a file is encrypted we already have FS_IOC_GETFLAGS,
> statx(), and FS_IOC_GET_ENCRYPTION_POLICY_EX.
>
> Also, the proposed documentation for FS_XFLAG_ENCRYPT also says it is
> for fscrypt,

Yes, sorry, I missed that detail in the flag table, I'll fix it in v8.

Thanks,
koraynilay

> yet this patchset makes ntfs return it for NTFS encrypted
> files (which are unrelated to fscrypt).  If it is intended to have a
> filesystem-specific meaning then the documentation should say so.


> - Eric



--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxhgWQAKCRDmj22qf5IG
XObXAQC1EML+WkIwRSIwpunYTDXuZGtP61IEuCtVSlgtWrUdRAEAr0ykZyqSbM9m
yXV2fYhSqXGPCMdejOai0l1IFTTvzw0=
=WXzj
-----END PGP SIGNATURE-----

--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1--
