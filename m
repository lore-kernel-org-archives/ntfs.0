Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008499;
	b=zsGD9s7tb4vG0Zrd7RjffMuKUMO7beoKDDJxIxz34zWAZty00qe5fGZfZdzqJGTAHOhj
	 IYwRh2VsOvz4qNQgKD0gHgCw/akf7mYROKa2kuk7sEoQ1nakdFVwldEyfMrvp0YhJsgUo
	 PeZI/JD6H3HwPOP0i1rUcDK9m+6y0yELCM/A76T+QAX5EfsdEac9g0ZUJRZLfx4Kxu5VG
	 uPo5CQwBAukrcNyNKVF5J8B/9u8WIdKdG+LuF6hAeahbyDsOyVc1RK10uJTmaDrKC9FbI
	 83aHpl4+imwNz02wAgpe36rQkI2a7KWXlBCLeBfkU7zy99H8EZYjNzEtFkJPBWgHeUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008499;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZJuEac9w/b1gBeWjItvvtdRHHyhsXy9TFy0Je0nvoII=;
	b=WDkVcRkB+GgQEw7Bw8mVaQr2/T8ummr83UQnizY3YcSgI26rKzwsYQhJNmlHt69OCmBu
	 5/nu2Ps+jd7wJP4Qo05Na2b4YWuaWaf2fCX1Vl0370V/VHETvfq8padk/l8nVYEq8Yzx/
	 xpG1cA1T4n4X/kn1seIXQQGzOh1iMHiwN1ZqoWpUOSt20ynctC3SRUw7CgOqi8tnJcyFq
	 pjl0rLGEJEnkGFoohASZDY/sR6WQZKAI2DT8OpQK2hy+xtBT80NT5s65S0wGGZ1vRXf0C
	 BEgd0u1AFwMuQ+OaLK96I4Y4di+1MQANLribLpbTDezsVIXog4QD8W6yo9LLfT9lADw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVSwdB+d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B0CE606A336
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 06:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVSwdB+d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E81991F000D9;
	Wed, 23 Dec 2026 06:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798008499;
	bh=ZJuEac9w/b1gBeWjItvvtdRHHyhsXy9TFy0Je0nvoII=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UVSwdB+d69IG/udGfsopeZge8Xin7aoB+Bpf1j5cV4oRBatAc1Ts9mo25iV4Y8DLu
	 NV9dpEIjIhmQ6nKyaSwXul7PX6+CUW6MziMAQIPKRNvKbwsP1N/VRfswJG60KERWlY
	 2EZoYrzLT+InBp9zcb0rZjNpte0W23kLOX8hkV7jnbB07Q+actk5yuHHGmqoMTYSg2
	 kI53JQ4dBWfP7RGjEUDvU6rZPRyaBW53fI/17P4k83uxByP2jK4BAq5/bpH1OlHQgB
	 xuS1z4cEWM9wE6xOqJ1z37ftRT7n0n89qvcC/SAQFIv+fkK/1w+HS7ffAxILjCN7Uf
	 jto7O4CD1Fdvg==
Message-ID: <sashiko-outbox-285663@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] ntfs: read initialized_size under size_lock in the
 iomap paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261223063104.1954641-2-zenghongling@kylinos.cn>
References: <20261223063104.1954641-1-zenghongling@kylinos.cn>
 <20261223063104.1954641-2-zenghongling@kylinos.cn>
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
Date: Wed, 23 Dec 2026 06:48:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: hot-path size_lock rwlock contention and cacheline 0
  bouncing in iomap
--

commit 0801470c4ae59a85187f544ca8978e1079826561
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: read initialized_size under size_lock in the iomap paths

This commit wraps reads of ni->initialized_size in read_lock_irqsave() and
read_unlock_irqrestore() on ni->size_lock across the NTFS iomap read, write,
and bio completion paths.

Link: https://lore.kernel.org/r/awfxvg7w_i49JxBv@hyunchul-PC02

> diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
> index d0d1a8402bc4d..1180b5d2a3e46 100644
> --- a/fs/ntfs/aops.c
> +++ b/fs/ntfs/aops.c
> @@ -20,14 +20,21 @@ static void ntfs_iomap_read_end_io(struct bio *bio)
>  {
>  	int error =3D blk_status_to_errno(bio->bi_status);
>  	struct folio_iter iter;
> +	struct ntfs_inode *ni =3D NULL;
> +	unsigned long flags;
> +	s64 init_size =3D 0;
> =20
>  	bio_for_each_folio_all(iter, bio) {
>  		struct folio *folio =3D iter.folio;
> -		struct ntfs_inode *ni =3D NTFS_I(folio->mapping->host);
> -		s64 init_size;
>  		loff_t pos =3D folio_pos(folio);
> =20
> -		init_size =3D ni->initialized_size;
> +		/* One bio carries one inode's folios, and they stay locked. */
> +		if (ni !=3D NTFS_I(folio->mapping->host)) {
> +			ni =3D NTFS_I(folio->mapping->host);
> +			read_lock_irqsave(&ni->size_lock, flags);
> +			init_size =3D ni->initialized_size;
> +			read_unlock_irqrestore(&ni->size_lock, flags);
> +		}
>  		if (pos + iter.offset < init_size &&
>  		    pos + iter.offset + iter.length > init_size)
>  			folio_zero_segment(folio, offset_in_folio(folio, init_size),

[Severity: Medium]
Can taking read_lock_irqsave(&ni->size_lock) here and in
ntfs_iomap_put_folio_non_resident() cause lock contention and cacheline
bouncing on hot I/O paths?

Both ntfs_iomap_read_end_io() (every read bio completion) and
ntfs_iomap_put_folio_non_resident() (every folio of a non-resident buffered
write) run without runlist.lock, and ntfs_read_iomap_begin_non_resident()
also takes size_lock on every mapped extent lookup.

In struct ntfs_inode, size_lock sits at offset 0 of the cacheline-aligned
big_ntfs_inode alongside hot read-mostly fields such as state and vol.  Each
read_lock_irqsave()/read_unlock_irqrestore() masks local IRQs and performs
two atomic RMWs, dirtying and bouncing cacheline 0 under parallel reads.

Since these readers only need a consistent snapshot of the single s64
ni->initialized_size, could a lockless helper modeled on i_size_read()
(smp_load_acquire() on 64-bit, seqcount_t on 32-bit SMP) avoid the IRQ
masking, atomic RMWs, and cacheline bouncing?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223063104.1954=
641-1-zenghongling@kylinos.cn?part=3D1
