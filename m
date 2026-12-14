Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227285;
	b=oUlApjE6Xabg9S3k74pR0qIA7Y2NhaYFzJe8JEnk3mNoLPsMozAsW87lbAbsWPO7SQwS
	 LA6ufCaF7KVRfT/2TkjCCWy1Z7a3ePKGGiqr6Ten5nF1e2xkY+9UR+aVGTIrjz+1v31Rj
	 l7W3+2Q8Izk9zeyUNr6ewJ46C4GnxhxQ18EhZRoLkvnut/xEK9khen54Prm7eQX4VzTp0
	 YqhM/bRENxuV9ptMIdLDgoapQeOZLQ8StdTFJGzzUDm0r4Uie04u6spBboSIHv7giaQTX
	 dX4IIj07buH//vJCl3/PpTOXT4IWTvnKmj94/y1nbwjPNUHNN630a7AU8kcfcsx988A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227285;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q5r+eQFEd8bHzc/dGHxwBwfQ0V4Iu0Fg9Ym2W1DNKEQ=;
	b=PPvE8GIxTadeHKrZ+i14ls0yEYaJzbK85ELB9+NlUoP27ArLrZi0NZbLouaR8nIKW3Sg
	 ebYjjY/FK9cpiF4F+R3kbemMVriHrPaZfhF5c6eP1/1zMIWR+eca+kHztxgCRpFrOVEsN
	 9p0TP5+Sru5K3dI2PXoSFmnFSxpwtboBlTwhPe4KlMLnqm2t7lumJ22L1Z3HmaRCmwDh5
	 ExEap1UVI2DirqKr2QIR5E2KBjEdrUS8O8i2I6WuH8oJHbMlPgmBM96/BC4Ybe+GMFVvI
	 2y9g4N6D3a5lggcAEJHsEJ8vhjt8FYD3IesQ35FkZ0yqO4AmdlV+cCMQK2I5ftkhT9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQrj+yQ+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7075E606A31D
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 05:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQrj+yQ+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE4381F00936;
	Mon, 14 Dec 2026 05:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797227285;
	bh=Q5r+eQFEd8bHzc/dGHxwBwfQ0V4Iu0Fg9Ym2W1DNKEQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XQrj+yQ+BHfOEElndPk24oEnACrCMm96PJFDE5pqNGj8Xju7vzqr+Q8b610FnLHAa
	 484DiG5daKXg0aprEwk6wJqksmbJbJnne8yWMqbOf7t6Kjaem39aBFqGGC5G4VuHXU
	 a7eLdOVfSyZN1BFK3NYBmfY/7xWt8lKewzv5RX4eXoFBiRvZDFd5miOMORq3XeAfxE
	 QZANHAWPYCfRid9Z8VRteGYzPyjvrtke48uZ3rRqrjGxv2G/sS9d52vjNYdehYWxNM
	 0FATZMdKNilIQC/QISjcT7ZfonCtiKVa7O9On4fbG32QvkUCM9IOt6+7CkmsT1MGfi
	 wQFtS42xKP0WQ==
Message-ID: <sashiko-outbox-267852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/16] ntfs: trace cluster allocation and freeing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dandan Wu" <dand_wu@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261214053715.1367049-3-dand_wu@163.com>
References: <20261214053715.1367049-1-dand_wu@163.com>
 <20261214053715.1367049-3-dand_wu@163.com>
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
Date: Mon, 14 Dec 2026 05:48:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: ntfs_cluster_free_exit omits rollback flag and conflates
  rollbacks
--

commit 161cac867acf5a8e1be75aec4b23011743256349
Author: Dandan Wu <wudandan@kylinos.cn>

ntfs: trace cluster allocation and freeing

This patch adds tracepoints for cluster allocation, cluster freeing, and
per-run cluster freeing in fs/ntfs/lcnalloc.c.

> diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
> index b77d99f7a87a6..ebaa5dc1319fd 100644
> --- a/fs/ntfs/ntfs_trace.h
> +++ b/fs/ntfs/ntfs_trace.h
> @@ -82,6 +82,142 @@ TRACE_EVENT(ntfs_file_fsync_exit,

[ ... ]

> +TRACE_EVENT(ntfs_cluster_free_exit,
> +	TP_PROTO(struct ntfs_inode *ni, s64 ret),
> +	TP_ARGS(ni, ret),
> +	TP_STRUCT__entry(
> +		__field(u64, ino)
> +		__field(s64, freed)
> +		__field(dev_t, dev)
> +		__field(u32, attr_type)
> +		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
> +		__field(int, error)
> +	),
> +	TP_fast_assign(
> +		__entry->dev =3D ni->vol->sb->s_dev;
> +		__entry->ino =3D ni->mft_no;
> +		__entry->attr_type =3D le32_to_cpu(ni->type);
> +		if (ni->name_len)
> +			memcpy(__get_dynamic_array(name), ni->name,
> +			       ni->name_len * sizeof(__le16));
> +		__entry->freed =3D ret < 0 ? 0 : ret;
> +		__entry->error =3D ret < 0 ? ret : 0;
> +	),
> +	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s freed %lld error=
 %d",
> +		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
> +		  __entry->attr_type,
> +		  __print_hex_str(__get_dynamic_array(name),
> +				  __get_dynamic_array_len(name)), __entry->freed,
> +		  __entry->error)
> +);

[Severity: Low]
Should ntfs_cluster_free_exit also record the rollback flag like
ntfs_cluster_free_enter does?

When __ntfs_cluster_free() hits an error and recursively rolls back with
is_rollback set to true, it sets the bitmap bits back to 1 and exits through
out_success with error 0.  Without rollback in the exit event, tools enabli=
ng
ntfs_cluster_free_exit alone will miscount re-allocated clusters as freed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214053715.1367=
049-1-dand_wu@163.com?part=3D2
