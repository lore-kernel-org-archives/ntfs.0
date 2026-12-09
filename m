Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833440;
	b=EwqPy+rflcjz71ndlCkn6yweJ9EKSpyFsygJpqbh96KTWVMmdcYtTxBEfCpMVrlvvAG9
	 1ZXUm3x+oMD5jado/KiSFSjIaYIARbN2VJLRYB7/SVfCt1SkwujAFqrCJmP3b0vS4kGE6
	 Z+pWshxJZF1yS3hxR3ZnzHPBMAZXMAdQmqGb1S66KNomjUYTmd4gYAsp8vYxKjESK4Irm
	 dBjNCr/P+E6EDyBGehMf4Wgp7xq40JnEKBSNqgDI62zPo5U4ChTq7VNW8Z5b0boBA3Oku
	 ENLv2sGDbX2YljwaFpZgbvPb0xzpGCDfrGAAzCmjs+fthO63geveqRI4z1mGqLubkaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:
	 References:In-Reply-To;
	bh=2k9pJSe6wUL9gUhTYLLW0cUoAKx3Mjo7B0ga3z/8y2c=;
	b=KiDglHfjmMmOk1zNKGcSUtq1kVmgmTuDwlvB/fCd+j3AY0VDlw+tXrFhro06lN52Avuo
	 V1CdnxqyogkIRxMhwmf2rrKgmNMDVLp9R/aOQGYgCbn+eKCXc3P/zalmn7DqDpv8Mb5bW
	 mJPzwi/kUA9qfTH8DVwqTSAdwClSm2oB8j0pVDEZdRbk62yP4feF5s/5vpAlvhRDIxO9F
	 vF669Cvc/Zcx+EACzO3zX5faPQcvxt8pgOXDtP5h++cY0SN8XU+taUtIbz4pZhinJfGOn
	 8j7obyHCvfDaIM4a04Ji0ZMOmbC4IVYCEY3PFtj4b1Bvx2YKmnnQfMWTMGFRTRkl8dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aZSnQP4l;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C878A606A699
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 16:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C878A606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aZSnQP4l
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1074532f8f.2
        for <ntfs@lists.linux.dev>; Wed, 09 Dec 2026 08:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796833438; x=1797438238; darn=lists.linux.dev;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2k9pJSe6wUL9gUhTYLLW0cUoAKx3Mjo7B0ga3z/8y2c=;
        b=aZSnQP4lp9LQuu9v4v6vO+jT+qimGqTYNV0F9IUHvRx8ZItUNDtl9wRuUrp1XquUcC
         GpUjFcRcLwDg48KRspv0KLZCXnwcYXJfDq3NBvoDZpI9mnLE4MSNx+FG/37zGnvwSCMI
         8RT7SYMkyhXCLgwOjPG9oSaQT/PLflgTD94mUh74D1HyWqnn1I7RwBB2ko9czENKn7Ui
         Ka3Kai9r10AFbNasOmpqPegcmIjm8PDCxIXZvd8+CJPGKRj5vV2AmNrh0myUO9+R05eZ
         NMnle3/2rRLDN3MpOF755jAuqXbOX2Ywi2li642NUUSSCksN6sqCUfYkB3BdlBWRJcIJ
         aLrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833438; x=1797438238;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2k9pJSe6wUL9gUhTYLLW0cUoAKx3Mjo7B0ga3z/8y2c=;
        b=YWZGEaSApdGwO2o+ffc6riX1J7vQjETVlQnkUCIdJx1HHpUKmPcTOrV8OLb/j/ZZPY
         Qa2hhhs4ery6DEAqv1K7QE0gQf4XBcni4miKXnmPstkFO5r+a8ZKoInG+FPmmh3Tl0Y/
         Ob8QMCAW+TK+3xcvjirV9bOXNl0HD8FFF1xRrjwBZ+XqZ7W8v+UO+Hhkz55cyOzk3qL1
         t4PLJyW8q3yEp+WG7GbPFyjspvt/kWNX8Qwck/b6ofXbk6BjxNIGWBO8jpbPxkHfG6Tq
         3+HAD6PHyihVuoMk727sceXi9pKv0BcVLcmuQqHh7bNObt9GJXmT/xm2guojJrl8tS25
         nvOw==
X-Forwarded-Encrypted: i=1; AL+hErHuxWrO1Rvq5V2SipOUg0PDYYmdQAyF22kpuHZ+81LtI5y9fb6RX0tGGhaefxWOqCzxcQDp@lists.linux.dev
X-Gm-Message-State: AB4q+uHAn9jdhG0V2WPn7oBDsaagv6mlPM6kRIw/LDR3gwCZZh9ixP3P
	TxpVMfsqeTQ74cMmxuSLlbEcoNuVx9PejWfvWGrBoJO8c8fSeEv7As42
X-Gm-Gg: AZFdTZcbNlIpMAlHM7/lEnwBtL+jJUMA9fzF6yvjTrT9eIxayex4szOA9QJsaW6e/yW
	3jRY0+DTqmdD5o/DPBRSnZBUKxrneqkBPM6mS3JojPrxerrYK8duw0Ecu3eWB4BKjXpFNb4kfAx
	u+PcHw312L9bg+atb79bO1n5QhOfmcQAhk9YYQCjh1e2m8qBCl151pOUXJra1H3EKYigXR/6Sod
	rBUOwh/g27syN3LhSUJJu6HaApKmHX1CP7A7ygOtrC6UwZe70c4cf4O+wZgUEECHgdAYJltSYqO
	bbJeXfiuOFoz+ylJs2yibUXlLSCHJpvFZR2WRlWqBM64epWbP9cKzBHAzkjiVBgKDyeNdN4UeVT
	km8aB1LFjtt5UbUvXIIzMh3TMJu84QtqsYNEQeIIyP0mM1mmTVM3pWylJWbnlJac8Blb3Va4VJK
	/uU77kN9TYSi2VshHq+aSgh2a9uq7ejW4cu0N4otqF/s2yFtxKbKGYtlU6qa0ME+3AyVl06cDFU
	xEGiYIfYPORTWcXjVHzCsBRetYERXIQifOsVHOzbeoVGDpwmn2nE2g9huP3ozJBE2WWSJekwW4N
	r+tmhQh4hw5M0k7IIUywpASK0BMRyvN6yvtN8tG/bBgsxRJg
X-Received: by 2002:a05:6000:2c13:b0:4c1:4d45:f5e6 with SMTP id ffacd0b85a97d-4e04adeb5a1mr5922464f8f.12.1796833438001;
        Wed, 09 Dec 2026 08:23:58 -0800 (PST)
Received: from localhost ([130.192.98.149])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad703sm7056162f8f.47.2026.12.09.08.23.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:23:57 -0800 (PST)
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
 boundary=a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Wed, 09 Dec 2026 17:23:52 +0100
Message-Id: <DNGCAJF95Z8V.20AQS0J7XWI04@gmail.com>
To: "Chuck Lever" <cel@kernel.org>, "koraynilay" <koray.fra@gmail.com>,
 "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee" <hyc.lee@gmail.com>,
 "Paulo Alcantara" <pc@manguebit.org>, "Jonathan Corbet" <corbet@lwn.net>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian Brauner"
 <brauner@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>, "Miklos
 Szeredi" <miklos@szeredi.hu>
Cc: "Eric Biggers" <ebiggers@kernel.org>, "Theodore Tso" <tytso@mit.edu>,
 "Jaegeuk Kim" <jaegeuk@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Jeff
 Layton" <jlayton@kernel.org>, "Jan Kara" <jack@suse.cz>, "Alexander Aring"
 <alex.aring@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>, <linux-cifs@vger.kernel.org>
Subject: Re: [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the
 fileattr API
From: "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261209143951.211723-1-koray.fra@gmail.com>
 <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
In-Reply-To: <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>

--a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Wed Dec 9, 2026 at 5:11 PM CET, Chuck Lever wrote:
>
>
> On Wed, Dec 9, 2026, at 9:39 AM, koraynilay wrote:
>
>> (NOTE: the v8 and v7 changes are just copy-pasted from the individual
>> patches, so please read them there)
[...]
>> - put FS_XFLAG_COMPR in FS_XFLAG_RDONLY_MASK only (keep FS_XFLAG_ENCRYPT
>>   in both FS_XFLAG_COMMON and FS_XFLAG_RDONLY_MASK);
>> - update ntfs_fileattr_set() to apply only bits selected in
>>   fsx_xflags_rw_mask;
>
> These posts are getting to be a nuisance.
>
> The size of the change logs above suggest this series is not
> ready to be merged, let alone reviewed.
>
>
>> 2026-12-09 14:39 [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>> 2026-12-08 17:45 [PATCH v7 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>> 2026-12-07 23:51 [PATCH v6 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>> 2026-12-05 14:23 [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>
> We have a standing policy on linux-nfs@ that states new series
> versions should be posted at least 24 hours after the previous
> version to avoid overloading our reviewers.
>
> Each time your series is posted, it triggers a bunch of LLM
> reviewing agents that consume tokens someone has to pay for.
>
>
>> Documentation/filesystems/fileattr.rst | 496 +++++++++++++++++++++++++
>> Documentation/filesystems/index.rst    |   1 +
>> Documentation/filesystems/vfs.rst      |  20 +-
>> fs/ecryptfs/inode.c                    |  13 +-
>> fs/file_attr.c                         | 392 ++++++++++++++++---
>> fs/ntfs/file.c                         |  98 ++---
>> fs/overlayfs/copy_up.c                 |   2 +-
>> fs/overlayfs/inode.c                   |   7 +-
>> fs/smb/client/cifsfs.c                 |   4 +-
>> include/linux/fileattr.h               | 136 ++++++-
>> include/uapi/linux/fcntl.h             |   6 +
>> include/uapi/linux/fs.h                |  38 +-
>> 12 files changed, 1090 insertions(+), 123 deletions(-)
>> create mode 100644 Documentation/filesystems/fileattr.rst
>
> It's not clear to me why linux-nfs@ is Cc'd on this series. I
> encourage you to trim your To: and Cc: list to include only
> those who truly need to review the proposed changes.
>
> Please be courteous.

Yes, I'm sorry.

(I kept nfs because I had it in the first version, but I'll remove it and
trim the cc/to list.)

Thanks,
koraynilay

--a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRJ2XvJtXGwULYEerQ0bnTtJTDoOAUCaxmAmAAKCRA0bnTtJTDo
ODDZAP0X1/n3LPhU5i1r8F+74bdO+yONlTFnULzzcH0aNAEe2QEAz4+aAa6C0x48
gApHXuTfusafbbzyi2ytXq0vWmYYMAI=
=TPi/
-----END PGP SIGNATURE-----

--a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d--
