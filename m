Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784713;
	b=ynkJO21wX4tFO067a1L8IYDgqA4ON7Ttb/HjXnW+JcCT5pVOEGN0tkMPFgKTliSFTrBr
	 JiJCckMoe5Rmj2ddsBxYG5jdin3rs6mXbd/GGqFXtu6KGDhIUnZD7nIjORxDcKl12UL2B
	 hRRGIMvPW+VpKhBHfYpZepRbE8+8JFHfVOSBqNcrkEjXYHPbJ8duULnj9NxTcmeSJ4hr+
	 CModKAUcXDGWLcZy6vWkhBZKGlWSgxS31UdhsWQpSAuvY2hYAfQZoc8lwkbZrGB7uLZQT
	 f7kMISM36zCNBSJ9KIOaVidmThuV0FEkaqf/h7ALlyLTUiVaj3fSq06YkkHKNwES68w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784713;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gUydL5pDykdej2qgXJXhebG9Sm/oOX/r2Q4W1IKgKpQ=;
	b=aIAhHuhB/AP3vXa1Iqfp98ym815E8FI9/JUbWKZy0bPCxXpVv94iJsR7KcQYoemLZYIN
	 tLG9zWNDAppa8xP7kxvoZ/2yfLhQB/mCih8lA0jalkTZnO2EeZlVaZU1K4Qoj6KJwh1HW
	 /jctdwFxUoD8dxNxoaAI9uudiZ9nuixiwsoiNvEU9e3obuhsrVkAMXyhWm8hMDcawLHFW
	 080MJkRjqHu9RroeSvYdIAz1fDY6gA0ukymxbhWyglc2T9yCOva26ak7HIjRjt7t38aQV
	 h6f2vFiLKmf3vBsk5XsR5pnJOvEkGetOhH/pkSBfJh+2o3+ielo4omLgcN08c7mTFNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aV5fBorY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EBC606A32F
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aV5fBorY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75EF31F00A06;
	Wed,  9 Dec 2026 02:51:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784713;
	bh=gUydL5pDykdej2qgXJXhebG9Sm/oOX/r2Q4W1IKgKpQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aV5fBorYUGS22hIRukU9gyrX1/u+R+wisgHQVWUomBNSxlccHl4ZOppmdJ60Zb6xq
	 ANquy+zCfUpXPYw3029M/cF+hLhMTAswfBf3stWf1YhGyb0QuYW/eaTwkvowi7NgLY
	 kVZN2s0KJGBfYGpGFG15D8vMjD2WTablE0i2EWfQAPbKEcyFD3cUcksLUeGRQ93Eun
	 5nb35rKsLNc+kXEwZWayVAr+UWLEFFMoz1FfcEe7Cj2f6J93f8R/L/MyOgBm/9rwf2
	 ixNixBK2YwQR0nmbJaCnM2Y9/AHbi0qdABIxZoBHupg4yRLeg1eE0I8IGD0sjOVyN4
	 KX7lAtRjCHsrA==
Message-ID: <sashiko-outbox-257912@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/16] ntfs: trace cluster allocation and freeing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dandan Wu" <dand_wu@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261209023610.1469006-3-dand_wu@163.com>
References: <20261209023610.1469006-1-dand_wu@163.com>
 <20261209023610.1469006-3-dand_wu@163.com>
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
Date: Wed, 09 Dec 2026 02:51:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: uninitialized &rlpos passed as const int * in
  ntfs_cluster_alloc()
--

commit 0d0de93e5f662cb38a301ac81cecb67ace4d54c2
Author: Dandan Wu <wudandan@kylinos.cn>

ntfs: trace cluster allocation and freeing

This commit adds tracepoints for NTFS cluster allocation, freeing, and
runlist-based rollback freeing in fs/ntfs/lcnalloc.c and
fs/ntfs/ntfs_trace.h.

> diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
> index 7e00016f42ade..a23382aeb6035 100644
> --- a/fs/ntfs/lcnalloc.c
> +++ b/fs/ntfs/lcnalloc.c

[ ... ]

> @@ -202,18 +204,24 @@ struct runlist_element *ntfs_cluster_alloc(struct n=
tfs_volume *vol, const s64 st
>  	u8 has_guess, used_zone_pos;
>  	pgoff_t index;
> =20
> +	trace_ntfs_cluster_alloc_enter(vol, start_vcn, count, start_lcn, zone,
> +				 is_extension, is_contig, is_dealloc);
>  	ntfs_debug("Entering for start_vcn 0x%llx, count 0x%llx, start_lcn 0x%l=
lx, zone %s_ZONE.",
>  			start_vcn, count, start_lcn,
>  			zone =3D=3D MFT_ZONE ? "MFT" : "DATA");
> =20
>  	lcnbmp_vi =3D vol->lcnbmp_ino;
>  	if (start_vcn < 0 || start_lcn < LCN_HOLE ||
> -	    zone < FIRST_ZONE || zone > LAST_ZONE)
> -		return ERR_PTR(-EINVAL);
> +	    zone < FIRST_ZONE || zone > LAST_ZONE) {
> +		err =3D -EINVAL;
> +		goto out_trace;
> +	}
> =20
>  	/* Return NULL if @count is zero. */
> -	if (count < 0 || !count)
> -		return ERR_PTR(-EINVAL);
> +	if (count < 0 || !count) {
> +		err =3D -EINVAL;
> +		goto out_trace;
> +	}
> =20
>  	memalloc_flags =3D memalloc_nofs_save();

[ ... ]

> @@ -805,6 +813,8 @@ switch_to_data1_zone:		search_zone =3D 2;
>  	up_write(&vol->lcnbmp_lock);
>  	memalloc_nofs_restore(memalloc_flags);
> =20
> +out_trace:
> +	trace_ntfs_cluster_alloc_exit(vol, &rl, &rlpos, err);
>  	return err < 0 ? ERR_PTR(err) : rl;
>  }

[Severity: Low]
Does passing &rlpos here trigger a GCC W=3D2 -Wmaybe-uninitialized warning?

In ntfs_cluster_alloc(), rlpos is not initialized until after the early
-EINVAL and -ENOSPC checks that jump to out_trace or out_restore.  Because
ntfs_cluster_alloc_exit takes const int *nr_runs, passing &rlpos warns
under W=3D2 builds (and fails with CONFIG_WERROR=3Dy).

On the rollback path, kvfree(rl) also leaves rl dangling when &rl is passed
here.  Initializing rlpos =3D 0, setting rl =3D NULL after kvfree(rl), and
passing rl and rlpos by value to trace_ntfs_cluster_alloc_exit() would
avoid the warning and simplify the tracepoint prototype.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209023610.1469=
006-1-dand_wu@163.com?part=3D2
