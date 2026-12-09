Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784632;
	b=VTy22L9tZs3EOCKWLoqYic9zsbkVtLQwXP2zw7Gl1Yy/ZhiAKK0YgfLaGPNZ5XOghi3Y
	 mWz/CQGGlblTMv7UffpYR/dbSgfbIHvO4txgxuwoUZ9xSZpLb3gU2OypHZj60Zb5DIoHa
	 Q1t4M0pAsMQECryMxEhJezJOURLP0E0uMkR8jrxZtRRKqD9eX6GQvhQhuYgRiZb2OzIFX
	 K55cDNvvNY00ViJoR+I063XHGHEyB6fTmktC1D6e54hQ3+4R7+oSjj5gsNjf9mJBbB+Y5
	 Dtb4YHDs3p/mxDq9WemCTs+C/8vLJ/UqG6TAvE1V7vwHFib9RtumC8pMeBchUAE5qng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784632;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cGOs0Kyl95P13mfOrQjndayGyZGfiLvUsNtWHlBPq8M=;
	b=5WZ1xfVKVW3iD1opL6QkDrD4+cRQ9zWe8AVpwV1VAFI2fa/qUquZDWjjXWTYW3/B8T87
	 nbE5Zsuw+uxoyVu6t16LTKgA4QwkqIE2VVZjeH0Bg/XSK9t4057QLwFCL08yte3lUKxQ9
	 saOZ18a5ziFtNtptUaInXS0FO1Rr2ynQFQEeRO2UYx70qtdJgMA53Z7tL6GaBLiQL1Axo
	 a4xwLl0C3L7b4v6ZqnAMmkaoxzchYk4dFt9doeLy6BZCIZ5rRi0E20aTDXf0ZKdxRurM8
	 KymAwAu5HGQWRcXIcQf45z7Wnwp+Y42AIOXcSBoL9FLtk9tOKXSmkueBIS6DxuGr29g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UApwY+lG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F9B606A320
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UApwY+lG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B35E1F0092B;
	Wed,  9 Dec 2026 02:50:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784631;
	bh=cGOs0Kyl95P13mfOrQjndayGyZGfiLvUsNtWHlBPq8M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UApwY+lGAlNswFx4Dov002Mo4RU7izQv7RQig5CoK4IJrq+CTI1F+yp+A+YAewdmL
	 mpqvoUYqRhg/OVFv63FPwChm102bQ++Q2AO995pO8ZQlpSy+tA80lyoK/ND6AiTzKH
	 GSC3P77QPL47bBjiNx3peMFeN/wzgBohcoEs4yX5NaSRus3+g20QjsuXJacHjTxPWs
	 fUC/2pa5m/YG7M9yoalK6uRl9I1AvpFj8KXgq7owGlQ8QDrlW7CpNn9XtHntdClYsk
	 M78q/dwBSobuLz154Vboz3RTcVQ9VFzGl9Me18OkJ8OYqzPElbnRm3dir56JA+6b/R
	 8wuEw8wn91ZZA==
Message-ID: <sashiko-outbox-257910@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/16] ntfs: trace delayed allocation reservation
 accounting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dandan Wu" <dand_wu@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261209023610.1469006-10-dand_wu@163.com>
References: <20261209023610.1469006-1-dand_wu@163.com>
 <20261209023610.1469006-10-dand_wu@163.com>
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
Date: Wed, 09 Dec 2026 02:50:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: untraced dirty_clusters reset on ntfs_cluster_alloc()
  error path
--

commit c92b6e9dd2f2e5553b7b3873f6526128a59717cc
Author: Dandan Wu <wudandan@kylinos.cn>

ntfs: trace delayed allocation reservation accounting

This commit adds trace_ntfs_reserve_clusters and
trace_ntfs_release_reserved_clusters events to track delayed allocation
cluster reservations and releases across ntfs.

> diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
> index a23382aeb6035..aa828b39b3496 100644
> --- a/fs/ntfs/lcnalloc.c
> +++ b/fs/ntfs/lcnalloc.c
> @@ -778,8 +778,12 @@ switch_to_data1_zone:		search_zone =3D 2;
>  			err =3D -EIO;
>  			goto out_restore;
>  		}
> -		if (is_dealloc =3D=3D true)
> -			ntfs_release_dirty_clusters(vol, rl->length);
> +		if (is_dealloc) {
> +			s64 release_clusters =3D rl->length;
> +
> +			ntfs_release_dirty_clusters(vol, release_clusters);
> +			trace_ntfs_release_reserved_clusters(vol, NULL, release_clusters);
> +		}
>  		ntfs_debug("Done.");
>  		goto out_restore;
>  	}

[Severity: Low]
Should the error path of ntfs_cluster_alloc() also emit
trace_ntfs_release_reserved_clusters() when it resets vol->dirty_clusters?

Below this hunk, the error path clears the reservation counter with
atomic64_set(&vol->dirty_clusters, 0) without tracing the release.  If an
allocation fails with -ENOSPC while vol->dirty_clusters is non-zero, trace
consumers reconciling reserve and release events lose sync with the counter.

Using atomic64_xchg(&vol->dirty_clusters, 0) and emitting
trace_ntfs_release_reserved_clusters(vol, NULL, cleared) when non-zero would
keep the reservation trace accounting consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209023610.1469=
006-1-dand_wu@163.com?part=3D9
