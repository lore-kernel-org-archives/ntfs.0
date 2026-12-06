Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565709;
	b=SNPEV9jbsBSl4vb+zJHWkmj/7EbPghKKXWrfL65jG/6xGaRhnbXtcI0YkO31r9DHaNjM
	 JHQ0G7ozsCQMuB5bDP6UOFAzyx1DVsrITCAekPl2y6LYq8dDzdDnoOiffjBIUFxR7zVB8
	 HO06wXsgiV0Pmv4g1GHVtZ2ZcWSFwwZ593cCnXZu8wbhAorayvM1OI1Sp8HFYjFOxrjkT
	 k5fqdW/yZHnXFT/8GR9R4lnN9Mq5Pu25ZRshg9+UhSINpj8cSBMSycHcL1/kA+YF8sBqk
	 gzhy/7SsXXq7Yj+BIVnzr2K1l8TKM8KK8mW+jgbPl/cxdO76XTinHDB6FvAJ/QgErNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
	b=bMLW+RQjr5FR7+tPE6bTHZF7mDzTKZW6yvniwCm5R4frUMLilm2UPYKSTCAwg++sYXJT
	 7dGUbdGuup3HxBlosNQoXYnnJ3HDjSqMn+9d44jMtZbWUrNKHx1w/fM4LuKb54mAweJ/N
	 mW91cBno9zNmsKnabOJeGeSLJ5KrSfKxfKNLz+CLCbGJR2VhxjczkGbMenN5XQ7gt10J4
	 N9KY9vTE90HEummWKB28khhr9CpXbY95CHCN91ugeYT/wMn1wjx5PS+vCWIVZGLuddBCp
	 xRvIIvIYS+xSbbdFh4tIMJDNWD+npw2lyV6qxIXV96Tf27WnrTxxQEH7qyNAUpYs5Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yG/IA5m/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D2A606A333
	for <ntfs@lists.linux.dev>; Sun,  6 Dec 2026 14:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D2A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yG/IA5m/
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so2863242a12.2
        for <ntfs@lists.linux.dev>; Sun, 06 Dec 2026 06:01:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565707; cv=none;
        d=google.com; s=arc-20260327;
        b=QRrQA21x9R/esvWSErdFjOrM+h8bmeDGgboYeP39Nl21FKzIF3JeUmPi96cUIJCGQm
         oCi1vApIQqpISu0A3mWz3Dz+moXsVeVq6JiCWGTqKLnahG7yhsz8s1F5rFETnmBl2Hee
         ESLPracWGvlNvQqqTR3yLLlLMh1CjTJc95KlPOqrVQFsCe0hVhveGCKw2QtDPUZS0OOr
         iR98O5s4ybCmKj9oXXcuoo6RrBEpvF+rqikD/ZX7moduDfhHeeJUMAE24FSMGvKbIRWf
         uyvx1o9/sPdiSG7ac0lXeOyMIXR+P4WonuaHzMAxyrwi2ZJu86D6ltZXuPJiiEFzBfGY
         q2oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        fh=POUNE4R7RTBlMUc496yk09f9ll2PTpSbL6WXZRA4OzE=;
        b=g5E98/3OZGUAwDVLG6n4XVHxyYgSiPN9xUCgiVmR/mxohK5FpIfTMQCAaWZQF58Kmk
         r7QRdSWsGjqe5DyhnTJ/4dHcxGtLh/+kPUhO/n+P7QSe4s2gLqadbnG1Qxd29x7/BVWU
         rIhBTnkbQL368pALA99gWVy7C3uI+VUQj9Qc68PWxwxECxoztS4joOplqDHPgTn6VMl7
         0wVLaKqioheVO38M4pJt9qixtCAlHrCiASG8Lr1cDkxqFb6kQbzcukcNQYu35F6AFjkj
         icF5f60adBbOo7fEM74lzfh7vtAlJn5TSGzXzaY/S8kS6/B84W5Cn2m/2HBqezvjrOQI
         ie1A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565707; x=1797170507; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        b=yG/IA5m/WZH8rxLoZW6LO9uZ6tAA4ouHKRLRloS91vaCgA7cHSKPP2E8fO3jwvsVKJ
         lSdYI9x4eUizBTpEEjuh9Puxg/WKq6E+oYYSUFfV0D+Y9eu5rWEmxm4ES2FYBLAjyyjF
         rIeyp8uEl25OPolH8IhEINIGGJ7aoR/QhoUD3HdCuCK5zxtuHTYSByd2LF4Br1azDAMv
         QKkKAuA0Y+uDZ/UymZ46hogmWPN5Z+Ux4CAu6RKxEttcyVSy8xS5Q1EjaSmEfVHrz5rJ
         h0cNP4+BIswZGOaxJgIUO5921kmehEb7+iDCVD+Kkk6qRpqmQRsbqo0gJCn/Qz1dBRMs
         gllg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565707; x=1797170507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        b=XlraoVg4TCcoolE2aX/xEi6q6TooN41jvyZRPIRyzZz6Cl+KMUHdwI9p9Dm5fvjN23
         X5u2vmOyPpSFoBZmx719L45ue7K2KoylFVUfnXsNOQNQo06lvLegEaYpDyCRe3e6agZs
         Cu0w3dckCKsa1YcHgzs0K1quAY+tccopDNys/iQS0g6ZVKlNROweeZ8U1aQugAnjIk1N
         VhYTDvkpnAs9FtUhNVn5U46EIbaknu6fzH6OwOTaVDdKdFVM4LgRhlUZ0e2SrTyf8K9Y
         Zrvopdal1gsiHng4UOKtgHXwybTWmVNBnxjdZ2gSNfD2Y0YkYqILWf2ArBpl7m6r20JJ
         dNFQ==
X-Forwarded-Encrypted: i=1; AL+hErG4Js7t1jvBxQVfHZa7TY1yNf+pD1WLDrRryMqJxKCteah3tCI/omBbLPGqADAQvi85aMlB@lists.linux.dev
X-Gm-Message-State: AB4q+uFi01WMNWYsnNNpb1XNyHfBNRU8pPmGYAhNkkLikbadA2S4Xt0S
	3p76La+SwElkIo6mZFkNO37qKGirZtTKzDYZZ/Se3+7qo7Pmbu7PqJMOEM3kCfQQ5jOl5fUvJ5C
	MUtcIywE0KLtWVZwd+9+TrMHi49nlWnM=
X-Gm-Gg: AZFdTZfpwGM4hChlyef0vRLpyeMN+ZSKHHHnfD5UwkmMnA66gUiKM/Wq+Ke88UUFvsF
	nowIDHp/Bfxc0lcY9JJUQnOk5jBMAFGAQSSZ8ZWhNHXUvZfs9giYBopklVVxu6wRlrN4cS51qG1
	/FNDz4j70aHUkiQzGZsP2VGubK6ubvbbHrCxb2s2mUJB+u/kB95pYRdfO2jqB+TLiRdgAq6hIBh
	BBX4YUprmpfRsJ5sLp47F4aDIi57JcamHEsP7JtNOQPppcuCKtir5wcs/VlmbQlN90qWPEcQZXV
	ll0uh5FIyfhAX46W4dQGs50cxfa7Bq7q9oRyPjK1vEhCDQH2T3sqtO5mIAvglJjFyOKzQFa9KRt
	COh+95qHOca4A6Jmob3KMYnATBaYwCpFiunk7hgKKeIXcYrMa0wrNC67OYMcgc++MQFAQXg==
X-Received: by 2002:a05:6402:c9e3:b0:6ba:1347:5cf with SMTP id
 4fb4d7f45d1cf-6bcc04e40d0mr4036749a12.2.1796565706404; Sun, 06 Dec 2026
 06:01:46 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-1-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:01:34 +0100
X-Gm-Features: Aa3M54pdln4fXHGCNuYtIh-TI7H5K5JZKuVaPaiH-cWsxxLycjNIL0G3OkftpwQ
Message-ID: <CAOQ4uxjZwCwy+01wVG6M_zStJdqva1NXkePMVkknzzN8h4tWxA@mail.gmail.com>
Subject: Re: [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> This is a follow up patch series stemmed from [1] and [2], splitting the
> _mask change for the fileattr API into its own separate patch series.
>
> The series extends the fileattr API with xflags masks by introducing:
> - fa_xflags_{rw,ro}_mask fields to struct file_attr
> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_mas=
ks
>   selectors to struct file_kattr
> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
>
> These masks have the following semantics:
> - rw_mask:
>   * for filesystems: advertise which xflags they support changing
>   * for userspace: specify which xflags it wants to modify
> - ro_mask:
>   * for filesystems: advertise which xflags they support only reading
>   * for userspace: ignored
>
> This allows userspace to not have to do a RMW cycle when using the
> file_[gs]etattr() syscalls, avoiding possible race conditions and
> simplifying their usage.
>
> The series also introduces the missing FS_XFLAG_PROJID flag so that
> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
> any new xflag (like the one proposed in [2]).
>
> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
> converted to the new mask API as an example. Old programs will also get
> these new flags, which should be fine since xflags were made to be
> expandable.
>
> Documentation/filesystems/fileattr.rst explains how this API can be used
> by both userspace and filesystems along with the various semantics (it
> doesn't go into *too much* detail though, since that would mean writing
> the code itself). The rendered page can be found at [4].
>
> Please also check the specific patch comments.
>
> The series has been tested with custom xfstests [3] (generic/816-835,
> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> quotas and extent size hints), Btrfs, and F2FS.
> Note: these tests were written by gemini and not manually checked,
> before sending them upstream (if needed) I'll have to review/rewrite
> them manually.

v5 has "conditional RVB" from me on all the patches.

Good job!

I think that for v6 it would be good to upgrade this statement and take
responsibility for the correctness of the test coverage.

Fully reviewed, fully tested series is a good candidate for merging.

But also an invitation for more reviewers that arrive late to the party ;)

>
> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> (generic/832-835 above) when using a masks filesystem, I haven't
> investigated them deeply yet since I would first need to understand a
> lot more how overlayfs works, but the robot's report is in [5].
>

This comment is (hopefully) stale?

Thanks,
Amir.

> To help me develop this patch series I used Gemini 4 Hydrogen/Neon in
> antigravity-cli to audit the code, find edge-cases, propose possible
> fixes, develop and run the tests above and help with
> comments/language/style.

Thank you for disclosing that.

On a personal note, since it's hard for people reading that to know,
I would like to say that your work on this series has been an example
of good use of AI tools, with plenty of supervision and personal judgement.

For fairness, in my review of this series I used AI tools to help me find b=
ugs,
check bistability and suggest code and wording for some of my comments.

Thanks,
Amir.
