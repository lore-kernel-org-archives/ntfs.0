Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890864;
	b=Jz6Sxh4ZkP36IUt0QoUJmJnDneY49svRkU82lwFxvJ5X/zE9w8t4LTMRftKRiQz4/OCZ
	 FryMxAwY/a/F0BQUE7lCM+baL5IQFLZ+TwGp/lTWQ2M+H/QvbvwdVqMi6gsr+nBgttNMx
	 iJfFow5GvKS4gXq4uI6/a7i5ObEKpGVf6/lqmBMIAn1Tr3IFz+/dB+SAJu7Iz0p8HWlDk
	 vxbbqBBdXeIJYdRSur0S2aHUwoVh4iyMFOqkm9FjvT5m8jgm6YE+/+9n8I8c3uMAsioTH
	 5D01HxUfmHyVg0YyFi+t2GE/3pOWr6FTfGlIlQhkv6Gsupq6FUnBDuo93/lnQ7m1elw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890864;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Co7iAOfNMhEjK1shZE+a4m2CpDZkTbIhfrZC6FLzikw=;
	b=nEVY3QeioNHOtXeytK0R7OPHDKJFOLNT2dY4vE3hbCqv9UL/KcelVrURByJyr5b/3IvZ
	 5RjCqQu7k2C0YyfFTzAfDERP1kXdTeGrP0RvyMvmLBaTi1yMGJ1sqZ5t1vUNpvfiwUftz
	 NgGqqRy3TyoOyXTUdS47c+tkeLtIGk2+utNt4LTuARCrufrGMD2NQyWE9ec9Q64Yt1Dg/
	 OIfGuqqFICt3fENMp17+UFshIla8UOZnVG4NDKkncgJSeZGh/CbrbC3BxLNmCDRYQrMDg
	 ITOHYAtUFH/877TvvlfFFi5Zl82tBtQs5E9HEBH04LGWRfQlZhwXpYGgkcUBtYmmGCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AToh7ogu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80188606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 22:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AToh7ogu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14AC31F000D9;
	Mon, 21 Dec 2026 22:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890864;
	bh=Co7iAOfNMhEjK1shZE+a4m2CpDZkTbIhfrZC6FLzikw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AToh7oguSdcbQVRI3+TZlA1dbFKC6M+q+Gnqa4SfLgro5BpJli7f5ffdxFnZyDeFJ
	 6Z3D/NaGdP82qQtwpPtyEAbwqxaJkFt/z0kFKL5m9zJcICt+d+Gz3CElMHAxzHng1e
	 zBjAAOhhGMmWORtAIVggFTkvSfcotHgz4LjfL1Zr95pk5H2Ug57LOn0dnLKtwj2Hd1
	 YNqEdv/UbU6pGhWDl9X+tsZZBOCTX3aiHSlEv6b2PTztip6vPOpeK3kufAchFIPmRF
	 cD4ZMlYBZ9wk+YzJhWx7fv1aZL/CJW2MhL+mFtrhQa4tHju/3qrv0/o6lY55RNDk5f
	 gjvOCvU+zmnaA==
Message-ID: <sashiko-outbox-283384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: check the new name of a hard link against
 windows_names
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221220001.46608-1-evanfengff@gmail.com>
References: <20261221220001.46608-1-evanfengff@gmail.com>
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
Date: Mon, 21 Dec 2026 22:07:43 +0000

> With the mount option windows_names, creating or renaming a file with a
> name that Windows cannot use fails with -EINVAL.  ntfs_link() does not
> call ntfs_check_bad_windows_name(), so a hard link can still get such a
> name.  ntfs_unlink() does call it, so the name cannot be removed again
> on that mount:
>=20
>   # mount -t ntfs -o windows_names /dev/vda /mnt
>   # touch /mnt/PRN
>   touch: cannot touch '/mnt/PRN': Invalid argument
>   # touch /mnt/good
>   # ln /mnt/good /mnt/PRN
>   # ls /mnt
>   PRN
>   good
>   # rm /mnt/PRN
>   rm: cannot remove '/mnt/PRN': Invalid argument
>=20
> Check the new name in ntfs_link() as well.
>=20
> Fixes: af0db57d4293 ("ntfs: update inode operations")
> Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> Tested-by: Baolin Liu <liubaolin@kylinos.cn>
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221220001.4660=
8-1-evanfengff@gmail.com?part=3D1
