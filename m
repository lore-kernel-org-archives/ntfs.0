Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758063;
	b=1Zqjmy8TsYyh4/yTnvZNs8NdmWRy982nlG3M2FOz26Stw+lHaqZc3CLejK5riDyKWPEL
	 RhTJPok8Sc8wtEKOaN4ic/vqDxUWGZrMnKpNI4tKQw9Hol+cGBftXVYVWrnJ61IlQmlWz
	 sx7D33Xvbxkv76jWbAjZRb2n9eGj/uiCbi4qaYzyq/oP+n05N/o+QQV0lUObWPLZtzU9B
	 R+vaE98YYSCxnYsQ01BaDpdVLF7h0KEJx0rwWh0P/xNqvUBAhDILBppi8xWviisCmWzD7
	 xD995uYVZiS9kqOW2tZLjpwCaEgyJd2p1vZA/7kY1mNtNNF9hkYWa14ms2BtSQ1PuEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758063;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wLIJaTgQugGfTIqf4opLnEps1U4Yf/HeuK5lg5WIZGM=;
	b=JQfa1iZsAYtsIIMt3wxXK6kRqObqbUnSetjP81S7fFXVCyExeTLLeJ7MBHuiZRLIdRt/
	 fD+nQV6pffwKN0nP68QVwObq547PveAbmZQmUucvVrAfOvAiQsMIWkAm1f/KdmwzZ/iyN
	 SXpyDRlT85j7NbHTK2UaOrAkpW4XmputGnyDGkrZisRHd2B4jWGZuyhHlXugKtsaaeraM
	 v25ubmqCqs9Elc2FCEz/TuLZojE0raYoJ9l6BrywzhOUObkHIkNnwKEN6qVWaXURCaXwo
	 2NfjRvO9C327ijcaoG0x6Ygo8XR3HRhOIUQ/ciuuwfrms+5gWulQZzWPIhepJZgBoZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHAjiSs3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B64F606A334
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 19:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHAjiSs3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3257B1F0092B;
	Tue,  8 Dec 2026 19:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758063;
	bh=wLIJaTgQugGfTIqf4opLnEps1U4Yf/HeuK5lg5WIZGM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lHAjiSs3QlChyyTXkEofREBLZPhNS9jsCOZfE/MnwKkr7Ate1HWgaHZVWxUJ3NyAM
	 eajuBZIkNt6gYKCfAvGIpxi/12PK4PrwKln63MTFR8f/8bzF9X5vsZ8mZ6ghkpHZZE
	 fVKdQ9cFXVEkv5vSVplKLqBADi125/7uaoH2SYXzgRPnqpGdjKlpFgQf5u/+ZrJ1aa
	 /ESXhH/vbp4Oh/pCT+FQDI/JyVbeSC37aZY54mChmJ0w4S1DjA6syBE+fvEK6dE7EQ
	 zMQ1YRGgIvbnjeVenR5mD5UFsq9BaLeOCIVMRNT0isk/dhodL31cbfEzGD00CSo9am
	 Ci8lzDyJK+zzg==
Message-ID: <sashiko-outbox-257324@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 09/17] ntfs: zero new delalloc clusters even when
 writeback allocates them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v7-9-10746df5a0fa@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v7-9-10746df5a0fa@proton.me>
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
Date: Tue, 08 Dec 2026 19:27:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: unconditional exclusive invalidate_lock on buffered
  write iomap_begin
--

commit 2c6f283192671f2e4ea84f232a5e62ba5a0391f1
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero new delalloc clusters even when writeback allocates them

This commit holds mapping->invalidate_lock across
ntfs_write_simple_iomap_begin_non_resident() and switches ntfs_zero_range()
to ntfs_seek_iomap_next.  This replaces the iomap_valid check so that
writeback allocating a delalloc run does not abort partial-cluster zeroing.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index dbf1ee9e4a9dd..112319e19e195 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -726,16 +689,27 @@ static int ntfs_write_iomap_begin_non_resident(stru=
ct inode *inode, loff_t offse
>  	struct ntfs_inode *mrec_ni =3D ntfs_inode_is_named_stream(ni) ?
>  			ntfs_base_inode(ni) : ni;
> =20
> -	mutex_lock(&mrec_ni->mrec_lock);
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_BEGIN) {
> +		int err;
> =20
> -	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_BEGIN)
> -		return  ntfs_write_simple_iomap_begin_non_resident(inode, offset,
> -								   length, iomap);
> -	else
> -		return ntfs_write_da_iomap_begin_non_resident(inode,
> -							      offset, length,
> -							      flags, iomap,
> -							      ntfs_iomap_flags);
> +		/*
> +		 * A hole becomes delalloc here and the rest of its partial
> +		 * clusters is zeroed after the locks below are dropped: keep
> +		 * page faults, which could write into those clusters, out
> +		 * until then.
> +		 */
> +		filemap_invalidate_lock(inode->i_mapping);
> +		mutex_lock(&mrec_ni->mrec_lock);
> +		err =3D ntfs_write_simple_iomap_begin_non_resident(inode, offset,
> +								 length, iomap);
> +		filemap_invalidate_unlock(inode->i_mapping);
> +		return err;
> +	}

[Severity: Medium]
Does taking filemap_invalidate_lock() unconditionally here cause a
contention regression for normal buffered writes?

Partial-cluster zeroing in ntfs_write_simple_iomap_begin_non_resident()
only runs when converting a hole below ni->initialized_size.  Mapped
overwrites and aligned or appending writes never call ntfs_zero_range(),
yet every buffered write now acquires the exclusive invalidate_lock.

Concurrent paths like filemap_fault() and ntfs_filemap_page_mkwrite() hold
invalidate_lock shared across I/O without inode_lock, so buffered
overwrites now serialize with page faults in both directions (including
while ntfs_zero_range() may sleep in balance_dirty_pages_ratelimited()).

Inspecting the runlist first and only dropping mrec_lock and runlist.lock
to take filemap_invalidate_lock() and retry when a hole actually needs
partial-cluster zeroing would avoid taking invalidate_lock in common cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v7-0-10746df5a0fa@proton.me?part=3D9
