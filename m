Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498638;
	b=W3caLHzA1PLVTMVhKJFi+/ntg538OTIkvZYUNvZSzNtTcUp1nMUOZS8aIskdY8eBUr1+
	 vUq+xoOCGsJRKf6Yz5KMeqNlJgpa2waoGnE0hReDav7KawjekBLCkwbyFWoE8DwOxmlv/
	 J10eT3e6lchLa0Ziks/qo7lQazAlmh55P/E5+SRmEvpQbkOq9mEmyfbkyZxMKLma7EoMN
	 +BQgRo239XdhPXuVA8l8MqKXMZifa+68S8O0VetK2vDrkpYu03F8MSoW5KevYWzpB4wUB
	 JH6o4Jt6LRrmhxWPahm24nXpYz8FpdsFmSk6CDgQ/hMTbdS8mmSnJotYhwAV9zG5MMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498638;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=URhmVJJe/1mG12+kTvT+1azLlH59hF4T6c6jtIBhDwU=;
	b=WYLw01oHAkMJb6eiCFE6UMUmzWrcBzpojcQ5CZSsOEpIx4WOLfO+ljew9dx0G/CTxzAX
	 0MSgD6sRETNhAOXd4wTmXxy2/aJUig7RgLXislqpBo1AjFxX+/36mQXhrTGKeWckE6PB2
	 cWgUhTD4KtojBYf4kmJvjmfiqKyq5nxoU+JeBEaIL51PWDMVCHerw8Fjb+wWrg/IggYOy
	 sDfGfy8WgIOeu6vw+2ku6GZMIKoW2S5DLfSUSuNndYlOSEU29yaTgW8bhAPbUfkCzxlkv
	 u8JLrHi6b5gAKzgMn/Th5OfGQprjZc4+iOItNXtj7nvFxhMdDxpPzs5jA8/hvT6GtVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTkMYKu9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C282606A691
	for <ntfs@lists.linux.dev>; Thu, 17 Dec 2026 09:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTkMYKu9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A14D81F00936;
	Thu, 17 Dec 2026 09:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797498637;
	bh=URhmVJJe/1mG12+kTvT+1azLlH59hF4T6c6jtIBhDwU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CTkMYKu9XcROPLuJqORlOBirxVRuGsml5b9+FZ5Nw4Bb0bSsmUdWTmQtBZvj54bf0
	 mnvZ3r29RhyS8FfFOTdQJdZ/StovFQZTh9h6yepbN1ObZo4vtjGfv8cKMxRKrkd6Y4
	 cZLO7RGi7gjsprEVesD0s+drjWG+uEKKvZi0AFLJYTLMsmOrGxlV8wTEbsfyH+uWTo
	 sWZFwILdUw1xO8QWyEX9FfTOoYGYhstxZP0rEs1/3ywCMcgluKp5qTXCQc50PY8GGq
	 T7b8AR7ZCgJRTLGovcl4uXDJmJFxd53cwxvLfEHVbo0zUbJ9ORwGrFjvU2NiTJs5ZV
	 8GMlPTlAiNa0g==
Message-ID: <sashiko-outbox-274867@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/7] ntfs: mark the base record dirty on a resident
 write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261217085822.1713956-2-zenghongling@kylinos.cn>
References: <20261217085822.1713956-1-zenghongling@kylinos.cn>
 <20261217085822.1713956-2-zenghongling@kylinos.cn>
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
Date: Thu, 17 Dec 2026 09:10:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: unnecessary base record dirtying in
  ntfs_resident_write_put_folio()
- [Low] ntfs: Fixes tag cites 5aec1efb11ab instead of 4c99144c5e44
--

commit aebd7d70abdba2eb833808844338abe19ba5bd41
Author: Hongling Zeng <zenghongling@kylinos.cn>

> ntfs: mark the base record dirty on a resident write
>
> A buffered write marks the mft record holding the attribute value.  When
> that record is an extent record, the base record is left unmarked:
> __mark_mft_record_dirty() only marks the base inode dirty in the inode
> cache, and ntfs_write_inode() writes the base record only when its dirty
> flag is set, so the standard information it syncs there is lost.
>
> Mark the base record once data has been copied, under the mrec_lock the
> mapping takes.
>
> Suggested-by: Hyunchul Lee <hyc.lee@gmail.com>
> Fixes: 5aec1efb11ab ("ntfs: use direct pointer for inline data to avoid r=
edundant allocation")
> Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>

[Severity: Low]
Should the Fixes tag cite 4c99144c5e44 ("ntfs: fix mrec_lock recursion in
resident buffered writes") instead of 5aec1efb11ab ("ntfs: use direct point=
er
for inline data to avoid redundant allocation")?

The cited commit still marked the base record dirty in
ntfs_write_iomap_end_resident(), whereas the later commit removed that path
and introduced ntfs_resident_write_put_folio() without marking base_ni dirt=
y.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 616a40a7925ab..2635278535194 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -742,6 +742,14 @@ static void ntfs_resident_write_put_folio(struct ino=
de *inode, loff_t pos,
>  {
>  	struct ntfs_inode *base_ni =3D ntfs_base_inode(NTFS_I(inode));
> =20
> +	/*
> +	 * The record holding the data is marked when it is mapped.  Mark the
> +	 * base record as well, or ntfs_write_inode() skips it and loses the
> +	 * standard information update.
> +	 */
> +	if (copied)
> +		mark_mft_record_dirty(base_ni);
> +
>  	mutex_unlock(&base_ni->mrec_lock);
>  	folio_unlock(folio);
>  	folio_put(folio);

[Severity: Medium]
Does ntfs_resident_write_put_folio() actually need to mark base_ni dirty, or
does this cause unnecessary writes of an unmodified base MFT record?

__ntfs_write_inode() calls ntfs_inode_sync_standard_information() before
checking NInoDirty(ni), and marks ctx->ntfs_ino dirty whenever a standard
information field changes.  Dirty extent records are written regardless of
NInoDirty(ni), so leaving an unmodified base record clean loses no updates.

Marking base_ni dirty unconditionally forces write_mft_record() on an
unmodified base record.  For repeated buffered overwrites to a resident
attribute in an extent record within the same timestamp tick, each fsync() =
or
fdatasync() submits two synchronous MFT record writes instead of one.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217085822.1713=
956-1-zenghongling@kylinos.cn?part=3D1
