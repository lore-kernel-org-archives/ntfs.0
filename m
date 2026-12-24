Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126034;
	b=LH7DvH3Qw54yrFNTElF7AmUt6aPyj68Q6IumEuKjtKNdCeFRLpoSE3AevGF2GpMcyQLT
	 Bm6UPzOW0i/gxF9aWAfm6Q4IgjI2ruS9QqCzEc2zpM4tRaUeQGSdnNzgCmEqcLydlvkgh
	 UoL0XOxrbspr1ArREnbVQ0gPQ/I2OyxSFccncHxx5t3vWhdYeHIJsnzwjBw/YXNgmha6b
	 fuaONjXNipWrxvCLdPBztbGT8RuGLGXzhjJhD11k4Te4JYWAtw9Qlwp4emvfh5v6/th1u
	 5WoS7A5eGGJwBudmF4B8QxnJlnE/El0qCeZpGX30xgToRlVevOV/pWDZLquOlnWobuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126034;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0nmc5kl5BpJd4hvE0llS4N3pRDNkXjdePINWX7irFtE=;
	b=1lBuZ6FY801TWV9b6CyKtQob9ClBxVXWuZBs+BD/ORI3K/V+FM7FTqFBe2eDBJXnDsU0
	 RDa9Ozo1Vf/KBHYNvbTj5Y0wniL0BcieilQZBeqacQ5k2xPs37oVlC7fgzfxS70NPqQHI
	 N7S9GfcJWWKolGHSX9xi84/kmE+A+Wsw+oMgj3R5MzYenZ2d3oJ14SPaDUT+XnZRL7FDK
	 ipvk+QYYVnbNZt2IRAJ/nk7GvOAJFkknK8QiN3E9ErVzf0f7GJE+wq7On7cEM2I1qmZ+h
	 Kl0ygx+Z5kye2HeE/xRp1PExVs6FUVhHLIjawrtXUgeeAamMEKGkbBzWVQRn2QFZ4tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akOmu8pj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA04606A31F
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 15:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akOmu8pj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D3281F000D9;
	Thu, 24 Dec 2026 15:27:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798126034;
	bh=0nmc5kl5BpJd4hvE0llS4N3pRDNkXjdePINWX7irFtE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=akOmu8pjZJAtW7mRwvtJcXtVhkGvaYhLLAlioGzVKvOJVxEftaDh5KXF8HxM8hUCS
	 L/POXdGJeVD1gob3GgzO6/MqRGqZ8K7wA7Imcofp8+pmQInuPRZHNemcYYGN9GJ6+J
	 1bDunfo0arH0U2HFKXw/zlEXt7egnJsHpZzfpMNP+9DKFxMvmS7tsR5aM0Vh38qBjV
	 j/LVf9JSOoxgjcoSTQ54VAwCwQDdGj+WTsKUrP3NmQK8ogJBn0WgO3k0pFLrst9uXP
	 dzCExgO2wpoGuhxsmyXtrWwK+hUvyeKHxK+d2TBE1bX5IHobcWGH5lvvRSVZ+LiaCL
	 3V9jej4d9GkIg==
Message-ID: <sashiko-outbox-287470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: allow negating boolean mount options
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261224151715.665766-1-baolin.liu@linux.dev>
References: <20261224151715.665766-1-baolin.liu@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 15:27:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: Opt_acl fails to clear SB_POSIXACL on noacl without
  NTFS_FS_POSIX_ACL
--

commit 0ab24c98862c30948845ce7311c8b57b5aff2397
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: allow negating boolean mount options

This commit switches positive boolean mount options in ntfs_parameters[]
to fsparam_flag_no() and allows the noacl option when
CONFIG_NTFS_FS_POSIX_ACL is disabled.

> diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
> index a939484a01aed..e3fba01e3bd4e 100644
> --- a/fs/ntfs/super.c
> +++ b/fs/ntfs/super.c

[ ... ]

> @@ -244,6 +244,8 @@ static int ntfs_parse_param(struct fs_context *fc, st=
ruct fs_parameter *param)
>  			fc->sb_flags &=3D ~SB_POSIXACL;
>  		break;
>  #else
> +		if (!result.boolean)
> +			break;
>  		return -EINVAL;
>  #endif
>  	case Opt_discard:

[Severity: Medium]
Should this branch also clear SB_POSIXACL from fc->sb_flags?

path_mount() copies MS_POSIXACL from mount(2) into fc->sb_flags before
ntfs_parse_param() runs, and ntfs_fill_super() never clears it when
CONFIG_NTFS_FS_POSIX_ACL is disabled.  If mounted with MS_POSIXACL and
noacl while CONFIG_FS_POSIX_ACL=3Dy, SB_POSIXACL remains set on sb->s_flags.

ntfs_setattr() then updates the in-memory inode via setattr_copy() before
posix_acl_chmod() fails with -EOPNOTSUPP because ntfs_set_acl is NULL,
leaving in-memory inode metadata out of sync with disk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224151715.6657=
66-1-baolin.liu@linux.dev?part=3D1
