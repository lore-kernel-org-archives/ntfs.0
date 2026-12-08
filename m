Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704039;
	b=eTp+D0OTDZ6FWYhl85kDPR7TsLZ1jhOog6HHce3NThHRZ/2vGa4OHiRnEmcJ4/Ht88ig
	 ie2Dd3QVU67Rd4tNTWXVp0CL83jfpH0tvDDYE30RIhYNzWXhD0c9LcfN+0qfCmYQPSNyS
	 ytAR8zg3J7QR5tYJqagboUcanYPDdqVXOOZKZVebt4+27QdNTmI1TCU6KCLFuijPQnZCm
	 VdPuv04LfHpbm4UdkF6uhOqEwURA9PvXn+pFDd8xHc1UgGdwDkdhY9a+W/vOj0wNG/TeL
	 r48ESf77nUf0Eu7qOO9C5wDZrlwcL9ehlXw4Y8ofdzNZ8y374GsQ1YOrktHeSqPctOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704039;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=liyLZdHiwEKsbzmDowxo+G/bLRkSZNMbyIJmSUz0DFc=;
	b=V/7d+sgaXwaCBwg8JiUoxeuJkb1GwnwQmOLc6YqZ1phVRhoN4qP96ki+JfRPyMGGL9bT
	 LtO+l+kvPr+w+wZd88i3F6/eLswYs7xN83/TPFq7Vpj1kGmZ5OAL4gz+eDpzK2wGkAChz
	 CuZ8ceema/QkNcuksyz2ftgTHn3UyWRHGz4KNsoLwUIlj1DsFrDHl80EgjwUYhnvbTgLS
	 UuyhSv0wOgJV+I0cMOGsn/lyBOfWsA8k0+/IPFzM+MCNB8uSsTWRZfnRLYso/oyZWmvnL
	 tRZSW0Oc0gOd0r1OLZB/ocs5NlAMy9amgRlAi1fgH5wdN1nBHaMSMIoGH/Fky/xU7Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLAIsQc6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F575606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 04:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLAIsQc6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D4EC1F0092B;
	Tue,  8 Dec 2026 04:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796704039;
	bh=liyLZdHiwEKsbzmDowxo+G/bLRkSZNMbyIJmSUz0DFc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OLAIsQc6kOqlWbBxImJLemExhWrMawlTr7pcN+YEnR7VjgYnnoy9XkU4mlU+pmyHm
	 2hEj61Bnr0Tv68atldh+Eee2TDLD/tEjM29tDM6Bziap0Gi9pVJu1TcdIdJk7wXU+P
	 oCC+cW1oSScLA9k+Midb5aT7th6lLiNjbPJxzUGiDOhgInsSa60oxzsbpUd+zj13Ng
	 WiKsSb8P0yN1QxlOEC6ACbdETld8znquprsxTuP41QlcaP07OFujAaBt1pCeVsHltb
	 CGZQ4/zEYxdchT6zq5PKI4UakIWBOiFcH+mibdzsFKQdvHDk3FcW62rkaUn+0Eh7s2
	 WGdV0oOwQRR1g==
Message-ID: <sashiko-outbox-255739@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 11/16] ntfs: revalidate a buffered write's mapping
 after its clusters were allocated
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-11-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v6-11-90dd30989711@proton.me>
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
Date: Tue, 08 Dec 2026 04:27:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: persistent per-folio runlist.lock in ntfs_iomap_valid()
--

commit 34bd77b4563142d8b0fea99bc21731a977d74283
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: revalidate a buffered write's mapping after its clusters were allocat=
ed

This commit adds an ->iomap_valid() callback for ntfs buffered writes
using a per-inode allocation sequence cookie, so a delalloc mapping is
revalidated when another path allocates clusters during the write.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index bf8962731bb26..6f15b503c60fc 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -79,8 +79,55 @@ static void ntfs_iomap_put_folio(struct inode *inode, =
loff_t pos,

[ ... ]

> +static bool ntfs_iomap_valid(struct inode *inode, const struct iomap *io=
map)
> +{
> +	struct ntfs_inode *ni =3D NTFS_I(inode);
> +	struct ntfs_volume *vol =3D ni->vol;
> +	struct runlist_element *rl;
> +	s64 vcn, end;
> +	bool valid =3D true;
> +
> +	if (!iomap->validity_cookie ||
> +	    iomap->validity_cookie =3D=3D ntfs_alloc_cookie(ni))
> +		return true;
> +
> +	vcn =3D ntfs_bytes_to_cluster(vol, iomap->offset);
> +	end =3D ntfs_bytes_to_cluster(vol, round_up(iomap->offset + iomap->leng=
th,
> +						  vol->cluster_size));
> +	down_read(&ni->runlist.lock);
> +	rl =3D __ntfs_attr_find_vcn_nolock(&ni->runlist, vcn);
> +	if (IS_ERR(rl))
> +		valid =3D false;
> +	for (; valid && vcn < end; rl++) {
> +		if (!rl->length || rl->lcn !=3D LCN_DELALLOC)
> +			valid =3D false;
> +		vcn =3D rl->vcn + rl->length;
> +	}
> +	up_read(&ni->runlist.lock);
> +	return valid;
> +}

[Severity: Medium]
Can returning true here after a cookie mismatch force every remaining
folio in the mapping to take ni->runlist.lock?

Because iomap is const, validity_cookie stays stale when
ntfs_iomap_valid() returns true.  Once writeback allocates an earlier
extent via ntfs_attr_map_cluster(), ni->alloc_seq moves and every
remaining 4 KiB folio of a large delalloc write misses the fast path.

Each folio then takes down_read(&ni->runlist.lock) under the folio lock
and re-searches the runlist, stalling the writer behind writeback's
down_write(&ni->runlist.lock) in ntfs_write_da_iomap_begin_non_resident().
Returning false on a mismatch would refresh the cookie once instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v6-0-90dd30989711@proton.me?part=3D11
