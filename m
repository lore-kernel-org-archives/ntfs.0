Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703800;
	b=gHVnDNj/RwLxoXf5p59K27wrcpVIWgOlEZuTycPRQeC3UKPGtqtFYhu0dTKvBdpvIJRp
	 4hf7PxbG1imgVduuyvqKJuYIVfSHlO3YKu60XWhHBl4PADKA1dbfmlNP39h3UclT4Z90x
	 9wYYl43fLXvGSva7uU/Zgv7gLOatY2ySZjEmNjhx8W1aI9B4m+dq+zhBiECeExE70Qjf+
	 cwKKT6cxyH/Gb904Z8ly8RnRqvTjfZuTI73yvnOKXpSOMq2G8HYKgoyiz1NCPJUAOUjM3
	 xsvaPxTSg63v05NAautM/x8OLRC8zwMBUftCfa6rfGb1vOj5yb3spvva1N4I8ERE5wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703800;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H8nQM+ow/cKTDPXUuZkFKOU9kFo/gOu4FuBjle/m4ME=;
	b=dZoCBtCXWPaJkXog9uTh6ckDjZiVGTFRVglKSsBWGsWf/iISE1FSon+zTA43REsK26Sx
	 Qsm/St30E/iqkt4Kg4l4ur9dWQp+3namOULk9JXJDogTT3Y1pNCekuXfIy+yPSUYStHz7
	 DEcrxt4SMDhHSFVTZZ4X/5uDR+wfVfCD/RmLY2tITGihH/SCfX8ieC94731W26Ik/iKIx
	 0oUlAnk8eCF0pR+F0m2tGnUEoSChNyDVi7EdHEG0109lcgqSaBSvYFQrTNLKuWnAh5b/d
	 zjGSK2fpNv+ogHWZF4FsiXiiIjuPWUp/lo+OlyyiimNiCoDRbWGxJylnAWxwFgmKhLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TgsDKtIu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6D6606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 04:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TgsDKtIu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 448E71F00936;
	Tue,  8 Dec 2026 04:23:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796703800;
	bh=H8nQM+ow/cKTDPXUuZkFKOU9kFo/gOu4FuBjle/m4ME=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TgsDKtIuZYfZKX13mK50dlyh8s9Ey/NQ359gTxOUI4HxAEe5bpdY8m8rghCgkFKpI
	 /nbxAVEnCTDLWyGuOZlVTCzw7UWJ5nF4t0XlHHX4k49W0Ag7ndXMguIB/MFTDDgCCL
	 COtuF81svACGl3eGyyz78ahcaDyWGq0uHAq9YwA4LE/xnsh5O/Es5Yg/Uc0ppKKWNW
	 OzH/AdvQNjTLdKiPzoJE1TJt5ucXUv+gGxboVozvTWXaKSviz38uZiPVSnzCEhE920
	 AveNfS3MGqRwgiMP4EwHZyhdUtYPmqjZs9mD0rKf2ABNIgG7/VwEL+vX961RvPEoX3
	 4Smpz1JL5dmxg==
Message-ID: <sashiko-outbox-255727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 12/16] ntfs: do not subtract allocated delalloc
 clusters twice
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-12-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v6-12-90dd30989711@proton.me>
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
Date: Tue, 08 Dec 2026 04:23:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: stale i_dealloc_clusters on rollback failure in
  ntfs_attr_map_cluster()
--

commit 812c92fe5292e913ea7f5296a006cfdf8c5dfeb6
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: do not subtract allocated delalloc clusters twice

This commit moves the ni->i_dealloc_clusters subtraction for allocated
delalloc runs from ntfs_write_da_iomap_begin_non_resident() into the
non-update_mp branch of ntfs_attr_map_cluster(), and stops zeroing
ni->i_dealloc_clusters on allocation errors.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 5a226be44d909..1eebf467b202e 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -5743,6 +5743,13 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s=
64 vcn_start, s64 *lcn_start,
>  		}
>  	} else {
>  		VFS_I(ni)->i_blocks +=3D clu_count << (vol->cluster_size_bits - 9);
> +		/*
> +		 * Rewriting the mapping pairs above recounts
> +		 * i_dealloc_clusters, so only this path takes the run out.
> +		 */
> +		if (was_delalloc)
> +			ni->i_dealloc_clusters -=3D min_t(s64, clu_count,
> +							ni->i_dealloc_clusters);
>  		NInoSetRunlistDirty(ni);
>  		mark_mft_record_dirty(base_ni);
>  	}

[Severity: Low]
Can ni->i_dealloc_clusters stay inflated when the update_mp rollback
fails in ntfs_attr_map_cluster()?

If ntfs_attr_update_mapping_pairs_locked() fails, it returns without
recounting ni->i_dealloc_clusters.  When the rollback ntfs_cluster_free()
also fails, old_rl is not restored and the allocated run stays in
ni->runlist.rl:

fs/ntfs/attrib.c:ntfs_attr_map_cluster() {
	...
			if (freed < 0 || freed !=3D clu_count) {
				ntfs_error(vol->sb,
					   "Failed to free cluster allocation. Leaving inconsistent metadata.\=
n");
				NVolSetErrors(vol);
				/* The run keeps its clusters: drop the hold again. */
				if (was_delalloc)
					ntfs_release_dirty_clusters(vol, clu_count);
				goto out;
			}
	...
}

Because ni->i_dealloc_clusters is not decremented alongside
ntfs_release_dirty_clusters(), ntfs_getattr() overreports st_blocks by
clu_count until a later mapping-pairs update succeeds or the inode is
evicted.

Decrementing ni->i_dealloc_clusters on that path too would keep it in
sync with the runlist.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v6-0-90dd30989711@proton.me?part=3D12
