Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193850;
	b=bUDVDBzQlt1PJrO7oD7j3Am4RwBzIHEDSf+avc3lLb2LkL+v+fwyOi7c1C8LYtPtKmuO
	 sRfTJHORGFqyUwfpcU0KbG9f2keuNwfSv2QP4iLbF7u4wZVoqdX8VaknENxRmI9tnErxh
	 7FEVtiCbuJBwuEbn2EfOCEOSe3ogfsg/BIDhUsKsiBGbdf6N4nD6DHMDzVXQHClR/SbGZ
	 xTi/5lJoLXV+tdNmQVNqRUOjKW2U6WHnNFdJgvAPxZDhfM9eMFXzbtxCT/nUYlPpS7FGe
	 bq6gAWiXI5RJWulHkUM+vEDQtYEt/CH/BG41BWC2vJILwTbNlaT4FWsOvpGnC+/5wjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193850;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NIMlc5p0tMlHqwQgJ0idpyJG/vOK8lmtRtqIVyLkrJY=;
	b=tRwTPuV2bnf2O+VQFGuuTa3seyOBHcyvxCYTGggXEbPiCOPpfjylcZpDSoyyvN+HNB+8
	 kduWOQc7kpDCIC9zfSkONE+7TMoo8j2RvsaCCKMgJzLZv7eqYMhbvhIpK0LU3sMA7VwLa
	 pPtOyMQJvGWxTwcgAO54R7c+o0/uyV11bPJSDyn2nV516j4OqIPlXoswhBsR9bOho9VDy
	 Raths6qlA+Wcz+TrkPspdIvPFb1fFJ6Iu8+8dagAvBug2nUShHiBTqbU36DjWqqq7sQPf
	 MBgs9RFkVNONXlhLokaBtqVDpcyeqGyrRCcmPcxv7AIj+xmQ8oEJGYNPl1I4GaGJ0Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MwBEWMsb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71758606A31D
	for <ntfs@lists.linux.dev>; Sun, 13 Dec 2026 20:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MwBEWMsb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA3081F00936;
	Sun, 13 Dec 2026 20:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193850;
	bh=NIMlc5p0tMlHqwQgJ0idpyJG/vOK8lmtRtqIVyLkrJY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MwBEWMsbEX+CkoNAh8swnZOKgP4YnQVaHkZ1y+gJO6Abl+jI3sgjsd9658rjMgQSl
	 K1yc83eRPuvc+kFlSUt7eQPwzLtq7XNav+pQC4N8DSBGVzqknShPFcIPbi3+F3SFWb
	 6ICyO2naEniZx+dIz6cbJnap/24P3PUXnBMV+ui2XxERMqDI3+WKW/NbOq1O1wV3lh
	 CZrxlaw3jwSmDlSh3QnIMavMEw3+WDvowof2Vg7sESuZo+hoVk09EIGkQV1zyt+9x2
	 +ac3iRrrdboEdmpnW6E2OriqvQxa2T5p5Z6H5sXF3UpotBMENhQKDNt1DjEWxhb9K3
	 uyY9VpDJO2V/A==
Message-ID: <sashiko-outbox-267217@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: discard freed clusters before releasing
 lcnbmp_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261213201940.32534-1-evanfengff@gmail.com>
References: <20261213201940.32534-1-evanfengff@gmail.com>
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
Date: Sun, 13 Dec 2026 20:30:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: __ntfs_cluster_free() holds lcnbmp_lock across
  synchronous discards
--

commit 397bfb4e2c3d6cb229c63f1fe7c463d6875ca739
Author: Yifan Feng <evanfengff@gmail.com>

ntfs: discard freed clusters before releasing lcnbmp_lock

This commit moves the release of vol->lcnbmp_lock and
memalloc_nofs_restore() in __ntfs_cluster_free() to after the discard
loop so freed clusters cannot be reallocated before their discard
completes.

> diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
> index 7e00016f42ade..149faf08ab0e1 100644
> --- a/fs/ntfs/lcnalloc.c
> +++ b/fs/ntfs/lcnalloc.c
> @@ -1007,10 +1007,6 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, con=
st s64 start_vcn, s64 count,
>  		total_freed +=3D to_free;
>  	}
>  	ntfs_inc_free_clusters(vol, real_freed);
> -	if (likely(!is_rollback)) {
> -		up_write(&vol->lcnbmp_lock);
> -		memalloc_nofs_restore(memalloc_flags);
> -	}
>
>  	WARN_ON(count > 0);

[ ... ]

> @@ -1050,6 +1049,10 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, con=
st s64 start_vcn, s64 count,
>  			rl_off =3D 0;
>  		}
>  	}
> +	if (likely(!is_rollback)) {
> +		up_write(&vol->lcnbmp_lock);
> +		memalloc_nofs_restore(memalloc_flags);
> +	}

[Severity: Medium]
Can holding vol->lcnbmp_lock across the discard loop stall unrelated
filesystem operations across the volume?

blkdev_issue_discard() waits synchronously in submit_bio_wait() for each
runlist element without batching across runs.  Truncating or unlinking a
fragmented file can run through hundreds or thousands of runs while
holding the volume-wide write lock.

While those discards are in flight, concurrent ntfs_cluster_alloc() calls
and unrelated ntfs_file_fsync() or ntfs_dir_fsync() calls all block on
vol->lcnbmp_lock.  On devices with slow or non-queued discard, this can
cause multi-second latency stalls across the volume.

Could the discards be issued while the clusters are still marked allocated
in the bitmap so vol->lcnbmp_lock is not held across the discards, or
batched with __blkdev_issue_discard()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213201940.3253=
4-1-evanfengff@gmail.com?part=3D1
