Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076154;
	b=fSSIFAJYHmqMCgse9X0t5Nb6c+9FRffcysnmgQg60PIPjPC00wsk+EbMhKbSGjw+2NXH
	 OejL03qK3rqdqWu6Mp4AbEJhVbrLrbdJhROOB+7B9KmBKoXZWXQzFY5QUl4YtOv40CyRB
	 N+3w2U8DtuZdJhzxyyMuCekyg7Cg4xu4WozYErsmdmk3JDyOnooUZLgPpPoN+s6MFaiXo
	 xfx25R3e9SltjvgJpIiK5pWt7PxUH++23DwvsgPEn91NDxi8SRdzBn31+R8h5dtg9/Abf
	 MieDd2CBUuShqSYFqGDBWn3LnzAIK/ZK18mi63puy01v6mJJBM+Y9vhEhoe4kZ5SSXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=OXE3rkBbIvHLnxJ+C8YCSIDbP4pCkS2siPdUTpu3Nnw=;
	b=s6Was1LKPLlKniYeS6A3tpXchyPcuRqEDiKNQ44evaH/Fw214vzG8+bo/Kvilsi9skQQ
	 g9P8Pq50NFlKbCHUPDSTCxo4PN6fCu70+FM8tWFhmSSSW+HrmIAvZBansTWTO59+w7uxP
	 6rwTQvQrGAoEf5/XY4IT5BLbvRTkmaUUwcUZkK868SqAJ0qz5p3SCzjl/S8SNWaIxAS0l
	 5z7LmsB5ZlxQPtoawZS6obQ6K0cs8Vd/AIFFwpvdth0YEnzxIF+DIzDjaZK1GeCNdpGrP
	 jCibOeV0tnl2v22CxTmwjtHpHToXPKYdcEdZkRb88YzzvozDAKhEpCmA59WfULRZB6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsBDZiAs;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ECD8606A327
	for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 22:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ECD8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsBDZiAs
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so6011197f8f.0
        for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 14:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796076152; x=1796680952; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OXE3rkBbIvHLnxJ+C8YCSIDbP4pCkS2siPdUTpu3Nnw=;
        b=DsBDZiAsVsxMnbQq44Ow+IgnrpF2h88Jq9usUz2XD3L90v2pJljdeKIVv3W1gfn6lw
         eMOvOVUPe3/pf3DzKn6KpVrHONQLgPvBQezUc7TRMcceodT+N/Hp1HEPs8qtOe2S5mv7
         yTZtXF6KDZjBwHazYCNbWkL8bnvhGhVg4YBCDiZvMlGFF5ojAr4cgHWZMXcDZ2mKjRDP
         mt70aQEAhZ657hE7Qk1oSp1iNAkf+QD72sult19p9HegtxPAoKfwTIRPuGP3mF3B2I5x
         7nAkH3JEc/9IIwhlkZ/uBE28JR3WNcM8QcsCw5VRugPUqM5tJwwHeyTd56zZbpwr5GDN
         JkSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076152; x=1796680952;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OXE3rkBbIvHLnxJ+C8YCSIDbP4pCkS2siPdUTpu3Nnw=;
        b=cpnTDDtHHqZy6OR5YCbjgavsv7NwYdJJwrlm61fZE/UAWj1t+wGr+Hwjq/qoGrRB1L
         zyYa2cuRFttO6UNk38oDtS+a3DIA6Bbt/ZCfnRqEkIMA0/UOPyfbCro1nRmr3auUcJmp
         5UDwN7skXy0h/8zYW6dcdldX508EKT2PqX15zL2QWKJmPbRH/p14ZME+FPxeqGsFJRxQ
         PSRCH+iUql6RdpldqcMQka1pkoZO0V8zl5gQbDUjyy0vMPPIRDyLmAviYonQs/Ftb0tg
         kEAXBXNGymtg3g6PSyxcGK2yQFcteGefYr/R6bMOs+KQ8k1rz0W65+enIAm+5y6CNWBw
         UPHA==
X-Forwarded-Encrypted: i=1; AL+hErF0Ptqmbsb0/ypDwJgrRVJi+EPN3Ri1Fq4satdJGW+phGIqMo91m8xJQp1eTPSTzP8K3mYe@lists.linux.dev
X-Gm-Message-State: APuU4Z/6RSsMxlJjhlYI9MKWs3zu0ruFv15fWabHrq2WZCmW6WVjWDjY
	egLe3BZ3nqSwsDGa1EnD0fgNevms0c1QgYz1AqQBiiDlXuZzpkbjZ+9D
X-Gm-Gg: AZFdTZd7MxCr6Gd0SIvyarRIHuCW1fq8bgzMfiunClaY2mdiPHr4DNaR4NKNUEiCPGt
	Yr+UXFCD+QdJwZ4J9MSxCSqCyHev4Cp7HAnqD3aNheJs9/dQ7ss+k6mjfYNZaEfQdLWqsjwAzWZ
	/XXpBd6Ct/aGY5N8QwRQpA9YARxZfUuNlTIFMSom/LSCxoTCSq+QrARKQCpKgHUxvsatXVcxK+3
	qln8YIdphmbS0f7K3mRHF4aBz50RCxAJb7EX18CodyUnXIJ5TisAg4CV5lWYa9bLBske45SEiLP
	V9ttl8neSDc93ovDD0uVMvwiZbC2W75L3rrGG5D4BUZC4y+ui5IS83kG/QB6XC7/eZZX0jzzEMv
	FNJbNXhDacqZtIglil2fKD6+3g9ULCq8Eg8gt71QPOGm0554MB8eE9BFl/7BTC0MLB/a4nodtxs
	9G+xZCmJuT28gWjCEFAgp2olQSLuFVQ9UCj8oqy5swPExWWV7G0XKCnyknXZ9G5Bry7lkeZvOzJ
	i20MxiKNtuCCtXNLrj8BPJTkVCKVYBlC3Vm+59v64rRwLYmlhREG1XWXbq9mTLNnXXLad2bxrr7
	t0NzvEJK1dzHEZi9u8iCX4DE3A==
X-Received: by 2002:adf:e189:0:b0:4b7:6a63:89b2 with SMTP id ffacd0b85a97d-4b76a638a20mr45411239f8f.20.1796076152234;
        Mon, 30 Nov 2026 14:02:32 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm67690706f8f.48.2026.11.30.14.02.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:02:31 -0800 (PST)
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
 boundary=c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 23:02:27 +0100
Message-Id: <DN8VUVEJQ98V.76UKE5S7N78E@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi"
 <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>,
 "Christoph Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "Lauri Gates" <lauri.gates@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
 <20261130194435.61572-1-lauri.gates@gmail.com>
In-Reply-To: <20261130194435.61572-1-lauri.gates@gmail.com>

--c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 8:44 PM CET, Lauri Gates wrote:
> On Mon, Nov 30, 2026 at 07:43:54PM +0100, koraynilay wrote:
>> Hi, can you try with this diff and setting both get_only_masks and
>> has_masks to true in ocfs2's code?
>
> Tested. With your diff, FS_IOC_SETFLAGS sets and clears all six ocfs2
> flags again, so the may-share series can drop its VFS patch.
>
> One case broke: on a reflinked ocfs2 file, file_setattr() with
> AT_FILEATTR_MASKS now fails with EOPNOTSUPP, setting or clearing
> NOATIME. fileattr_set_mask_to_rmw() fills the unrequested xflags from
> old_ma->fsx_xflags, which then include the read-only may-share bit. That
> bit is not in FS_XFLAG_RDONLY_MASK, so it reaches ocfs2_fileattr_set(),
> where fileattr_has_fsx() rejects the request.
>
> Could you fold something like this into v4?
>
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ static int fileattr_set_mask_to_rmw(struct file_kattr *fa,
>  	/* RMW filesystems expect to not have any globally read-only flag. */
>  	new_xflags &=3D ~FS_XFLAG_RDONLY_MASK;
> +	/* Nor xflags FS_IOC_FSSETXATTR lacks, e.g. MAYSHARE. */
> +	new_xflags &=3D FS_XFLAGS_MASK | FS_XFLAG_PROJID;
> =20
>  	new_flags =3D xflags_to_flags(new_xflags);
>
> PROJID stays because the code below reads it before stripping it.

Right, that can even be folded in the previous line when using the new
FS_XFLAGS_FSXATTR_RW_MASK (or FS_XFLAGS_NOMASK_RW) by just clamping
new_flags to that macro.

We could actually also remove PROJID there, since the if below checks it
against fa->fsx_xflags and not new_flags, but semantically it's not the
best.

> With that line added, all my checks pass on xfs, ocfs2, overlayfs
> metacopy files and ext4. Tree: v7.4-rc1, v3 1-3, your diff (zero
> rw_mask returning -EINVAL as in your tree), the may-share series
> without its VFS patch; x86_64 under QEMU.

Thanks,
koraynilay

>
> Thanks,
> Lauri



--c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaw3ycwAKCRDmj22qf5IG
XCDwAQCawhmQb9wokKU2YhXgBRuRWN6CMAo6ZWyio553HzU5DgEA3127OOeNtVXi
Vq461+7bbvacx+20C/0RHLM5icY06Ac=
=2lYE
-----END PGP SIGNATURE-----

--c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54--
