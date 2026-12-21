Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847528;
	b=JzjYozGBpk4l5/3wJfxxLZlke/pP0U0HgYTZs0x8BVdfECtB1ezTBGFgJDTOX7LooOXH
	 yTsZOpEfdB094EdYa0wNoSdsN+TzF9Ds6hwTefp71hiP2YsHHnX/fV/Lq7beaJczHbOyn
	 G8/8Vm6+kalI2bP2HEmdBApXdasAsVXk6OAHlqTmv9ByiU7n1k9mrCTfoxgaaADubYC6d
	 +Gjw28YJxDUPF9YqPUs6unCTODvJiLddxnbMsipc6j4/ujMDqNDZMXUZJO8Luo1xTtD53
	 6BaaZz3i2rYm0jzMe6o6f3m69BEmPn2TlPhOODqyhCmy5cu+BSah3CM7zyzVsZZ20uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847528;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ghcJ2GCqTeV+YE7V7rb9D8axEnsCa/kirPGk4jAy3IY=;
	b=hPbMBVYbT+M4iNXrU5tgmp4MvTwo+UMnsB8zZUUH9rqLO/24CdtNVjjYoRWe38zOEtuX
	 BpP0byiHczCd5RLL1Jz5pUUQ6tQyIk5c8Ght5dLqg9T0w6mVXGEikE53/Q1iBnGPD49VT
	 BNURfvp2/Wa/ByHj1EAGg5hh4ObFq9ZSjTc8FUzr0f7H67CC1YNX2+bzb/WS9RjE2jQwN
	 5LqsZb2CwXs8mvvaH1RhZK5+bkQSdadJQ0nprIEXtdovDezfHA56dvvgXpgy2YS/w7PsB
	 JjlobZAsrw6l1zRZ85eofxKyZRbzww5MDueJeOOYIGpo6GP7rNksJI18GyA05cTWAGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpcPUfwr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CF2606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 10:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpcPUfwr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C6E71F000D9;
	Mon, 21 Dec 2026 10:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847528;
	bh=ghcJ2GCqTeV+YE7V7rb9D8axEnsCa/kirPGk4jAy3IY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LpcPUfwralbNlKXj4idh9Fumlf11oX1IRo+FaWCsqOzCVHFMqZcXPs1lwE+ywCn/h
	 giz+L/POtU3vZDYmSjPC2SbVx4Ek1jLQhbnRmXvMyCGBmOU42MvnqKoqwayglO/7KR
	 io0q2zIlfI4YM5XsxuQac7xzeAx2+eb+h8JrXrW3XQ9jGiHxVbFUYUqtELo4PFI7Aq
	 hPN4t9ttm51/wwC0rmQzXvF47UU9hIlxNwK4PALFdi3L1QYVAPOdRBJhruk0411x7y
	 EIobTgMkwegxq0pM2eb/+HH3gklZCrNjWbQaD7plXCEBnPaP+XdQF7B29oW76jl/fe
	 aa7WJLf9IqmJg==
Message-ID: <sashiko-outbox-281411@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 07/16] ntfs: trace attribute lookup, resizing and
 residency changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dandan Wu" <dand_wu@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221095207.2997647-8-dand_wu@163.com>
References: <20261221095207.2997647-1-dand_wu@163.com>
 <20261221095207.2997647-8-dand_wu@163.com>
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
Date: Mon, 21 Dec 2026 10:05:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: untraced size changes in __ntfs_attr_truncate_vfs(),
  set_data_size()
--

commit 1fc23be7ef189d61e56a2f2c6e281c01a844503c
Author: Dandan Wu <wudandan@kylinos.cn>

ntfs: trace attribute lookup, resizing and residency changes

This commit adds tracepoints for ntfs attribute lookup, expansion,
truncation, initialized-size updates, residency conversions, and attribute
removal.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 33ce9b81ffcdd..f45170cd53c90 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -2454,6 +2465,8 @@ int ntfs_attr_set_initialized_size(struct ntfs_inod=
e *ni, loff_t new_size)
>  	mark_mft_record_dirty(ctx->ntfs_ino);
>  out_ctx:
>  	ntfs_attr_put_search_ctx(ctx);
> +trace_out:
> +	trace_ntfs_attr_set_initialized_size(ni, new_size, err);
>  	return err;
>  }

[ ... ]

> @@ -5368,10 +5382,12 @@ int ntfs_attr_expand_locked(struct ntfs_inode *ni=
, const s64 newsize,
>  {
>  	int err =3D 0;
> =20
> +	trace_ntfs_attr_expand_enter(ni, newsize, prealloc_size);
>  	if (newsize < 0 ||
>  	    (ni->mft_no =3D=3D FILE_MFT && ni->type =3D=3D AT_DATA)) {
>  		ntfs_debug("Invalid arguments passed.\n");
> -		return -EINVAL;
> +		err =3D -EINVAL;
> +		goto trace_out;
>  	}

[Severity: Low]
Should __ntfs_attr_truncate_vfs() and ntfs_attr_set_data_size() also emit
size-change trace events?

In ntfs_write_rollback(), a failed or short extending write rolls back
initialized_size via ntfs_attr_set_initialized_size() (traced), then shrinks
the attribute via __ntfs_attr_truncate_vfs() and updates data_size via
ntfs_attr_set_data_size() (both untraced).  That leaves the shrink and
data_size rollback invisible in traces even when all attribute resize events
are enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221095207.2997=
647-1-dand_wu@163.com?part=3D7
