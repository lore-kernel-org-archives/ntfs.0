Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227767;
	b=5kJt9/69+jjoGjo4dHcyaHsZ7ZwbSl1IjZbKZOrHW6hI2qiFPFVCJrYedVB8ACWb1AD0
	 g0hpIbHHrPuEhTq3Dq8QkFIAObi7mNLsM6ThUWJyt9jN0pFMu6dJ1ZgF8EmjOIPd/4p62
	 /7Uj+FtqgO0VyXD4KwbAlfY/95lh+HOIr9KdQ6khM02bGU4jNrDshi2mPB90UYcpnNTaO
	 8IlVE77ped/86xgfhYsKNPUlSLbDMtsBWDtLAtw30CqUdGbjb4jjLxFfQ3/HeMdrM9Ai8
	 pXNe4GTMQo7EX0UsmoerNHdSH5WDBnH4/uAcf44KFKtw7V6fHzWvxczBaPem49xy04Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227767;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2GvtPP3zKRkxpaPqfkFWXEKI7vqBfewlhpw1asQ7jCg=;
	b=0eo04vayCmlfvy/eycC2vYQnh4N1VKwctI3oOa5QA4BvSBiLxolpHg+akdsfHEEEOZxP
	 yydQfEVmXPYcQ6sdkO8B+38h2MgzCDOCeW9vJnRrqqFNY/LLZLAVcx59peTnzhTjgWj9w
	 lpFMxjjmpWPNrngpLQOqOPRdR5XWfOH6+p9SCurqPm33lnmF3ieeo/oVUkdOLM9IlO8V0
	 ZYPeEdv+kctuktfqZgOFN0ySyP9EcrcqwZD0MqtTPHMDiuGCm96yOBheRysrmUCo1rvt6
	 /+pHAKeZPku4vrKeEJtzch3Hd97GpSzk55ToQcdVxyVXOMrAQuSzactoR7nMmWLGp5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vs234rUS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165D5606A31D
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 05:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vs234rUS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FEDE1F00936;
	Mon, 14 Dec 2026 05:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797227766;
	bh=2GvtPP3zKRkxpaPqfkFWXEKI7vqBfewlhpw1asQ7jCg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vs234rUSIzyf3cJp8btV9MqtZUZ1GcMHUROXzWjNWTR6QrDMJXLIvDJ4COZSR6/iz
	 y9iKhu+lZ+bIq+s7UI/zuJorcEXuKZ98Amq330U1ySVfxT/pmFBLOLJyfAtSuRRWBE
	 Cf+hFkILb7GU8Bj0XKhV5GnJUxj/X230j/GDSguJE0N7NtECWTalAE6GRiWUt4W+zO
	 3fywymkZwEp1tPoFLKB+zfVCLJVpbYpLWYlvt0isjmK8iapO6Yx3AnzMxmRKgtAEHi
	 hKdmiOqG3RXAI2+Nfy3y+J7eSf85S7RjUPBHC20jey/kfJgztXG1TRlclrNWvkJ92P
	 E4VdBnqrv4OnQ==
Message-ID: <sashiko-outbox-267868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/16] ntfs: trace delayed allocation reservation
 accounting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dandan Wu" <dand_wu@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261214053715.1367049-10-dand_wu@163.com>
References: <20261214053715.1367049-1-dand_wu@163.com>
 <20261214053715.1367049-10-dand_wu@163.com>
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
Date: Mon, 14 Dec 2026 05:56:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: unconditional zero release in
  ntfs_non_resident_dealloc_clusters()
--

commit 9a31945fc0a4ec50f8cfbebce492c63bac9a7fa2
Author: Dandan Wu <wudandan@kylinos.cn>

ntfs: trace delayed allocation reservation accounting

This commit adds tracepoints for delayed allocation cluster reservations
and releases, and updates ntfs_release_dirty_clusters() to return the
actual decrement using a cmpxchg loop.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index b575041d97bcb..970186a60dcf6 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -446,7 +447,8 @@ static int ntfs_non_resident_dealloc_clusters(struct =
ntfs_inode *ni)
>  		}
>  	}
> =20
> -	ntfs_release_dirty_clusters(ni->vol, ni->i_dealloc_clusters);
> +	clusters =3D ntfs_release_dirty_clusters(ni->vol, ni->i_dealloc_cluster=
s);
> +	trace_ntfs_release_reserved_clusters(ni->vol, ni, clusters);
>  	ntfs_attr_put_search_ctx(actx);
>  	return err;
>  }

[Severity: Low]
Should this skip the release and tracepoint when ni->i_dealloc_clusters is
zero?

ntfs_evict_big_inode() -> ntfs_delete_base_inode() calls this for every
unlinked base inode, even when it has no delayed allocations.  That emits
spurious clusters=3D0 trace events, unlike ntfs_cluster_alloc(), which
guards the tracepoint on release_clusters.

In addition, ntfs_release_dirty_clusters() has no early return for
nr_clusters <=3D 0 or old <=3D 0, so a zero release executes an unnecessary
atomic64_try_cmpxchg() loop on the shared vol->dirty_clusters counter.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214053715.1367=
049-1-dand_wu@163.com?part=3D9
