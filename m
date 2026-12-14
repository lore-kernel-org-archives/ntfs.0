Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227334;
	b=NbuN501oNKprRy20WWiMafkremVWqeSxNmkslIchBwu2xL+9hFAEcBr0jLCpPHuUvXwo
	 t63SyPYN4nk/LjqevCXN2eZMdw9sbyvIn/qxLBKpBaFygPsrZApHufO/vR6275leFJYFl
	 D38wGnNRBwKSPUHZRanohL61wHhJxUPiUBUMuMbxHSkklzT2hucqboJPk3/HGLIwO2VJN
	 LcyWhfZN9VZWn1KIodN4Rrg70F5A8uVj6pTwpwfnUvXPNsDoSu7dZSbmDU5ZN8D8lOcci
	 jBhgq7r04BDR17avZMPAO+nXf6p9YUpEJV3Y37r5+6T6QCQm01b3S0BxfQN+4vC+NqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227334;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qeoPKWFXkj+Rcnn/yg2DBy1Lw38IxkR/y3U04+f4vso=;
	b=kKqc98SYEDzN4u19ltnH6WEDbeOn7vKSeicv7M/YxoyTVcW28wcbnKDfxFN2rEMXL9k3
	 FW3SwL9s1M6mKyokV7YJM9yVpA38nnfz6gX4ZhKA5Ttjs1FjQ+VoJnviTGKZLreFrN9F2
	 4qEt7kJHoGaeUJ7vH8UFoK/gV5qLNLLWID3vSBbPoqJ7dhfe7FcB3Y2zncbVFl57mLmat
	 W5UGNcjACwL6RctCX7U09IYco24gUzwv9xo+loKF3Ou1k5Xngd/hbKawoS/ByRl2bsOiK
	 KlvOyga3vEL2u0SpEXEIxiHzI5xstFvcfUjCxWmcmUFehYDtvt4zYufKUsAgZM/BKtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRr6bkzO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356A0606A31D
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 05:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRr6bkzO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D2F81F01577;
	Mon, 14 Dec 2026 05:48:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797227333;
	bh=qeoPKWFXkj+Rcnn/yg2DBy1Lw38IxkR/y3U04+f4vso=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eRr6bkzODI145GbauKyXRoiaJP9bFR2w8VKmhhv7KDUsD0VbSB7d/BmEbz7TjvjD9
	 mfkBpW+FUU5pQSLD8iYTfPdc2S9IISdABeybne+BLrmTQ1ToFZ1hpbkzziVMGSffMP
	 oERflTfgJ6lauwktn/TAvMHjZg6w/DLiHRos3caoRiVx3vR5pRabC/TjPfDSJg3R2Y
	 T247sSBdqf8vMW4VNretLV6Yf73TeF/Lt6THDqt9nKc97tMx/wQ6TSEmFDo/YN4yC8
	 cYqYv+IX43kEeAXWN4aL+w1vTtjhPo2kNJrqKSJbhUiFQ65Xsr789xhZ6jqrTxJBRQ
	 VQOB3/C91tLQw==
Message-ID: <sashiko-outbox-267855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/16] ntfs: trace file size changes and fallocate
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dandan Wu" <dand_wu@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261214053715.1367049-4-dand_wu@163.com>
References: <20261214053715.1367049-1-dand_wu@163.com>
 <20261214053715.1367049-4-dand_wu@163.com>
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
Date: Mon, 14 Dec 2026 05:48:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: ntfs_inode_error_class duplicates ntfs_file_fsync_exit
  trace event
--

commit f69f74c6b23c9b69a555f7ac1bbc2560adc60c4e
Author: Dandan Wu <wudandan@kylinos.cn>

ntfs: trace file size changes and fallocate operations

This commit adds trace events for ntfs_setattr_size() and
ntfs_fallocate() entry and exit, including early error paths, and
introduces ntfs_inode_error_class for inode-plus-error exit events.

> diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
> index ebaa5dc1319fd..c299f13a56431 100644
> --- a/fs/ntfs/ntfs_trace.h
> +++ b/fs/ntfs/ntfs_trace.h
> @@ -195,6 +195,33 @@ TRACE_EVENT(ntfs_cluster_free_exit,
>  		  __entry->error)
>  );
> =20
> +DECLARE_EVENT_CLASS(ntfs_inode_error_class,
> +	TP_PROTO(struct ntfs_inode *ni, int error),
> +	TP_ARGS(ni, error),
> +	TP_STRUCT__entry(
> +		__field(u64, ino)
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
> +		__entry->error =3D error;
> +	),
> +	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s error %d",
> +		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
> +		  __entry->attr_type,
> +		  __print_hex_str(__get_dynamic_array(name),
> +				  __get_dynamic_array_len(name)),
> +		  __entry->error)
> +);
> +

[Severity: Low]
Can ntfs_file_fsync_exit reuse ntfs_inode_error_class via DEFINE_EVENT()?

ntfs_file_fsync_exit in the same header defines the exact same entry
fields, assignment logic, and printk format after resolving
NTFS_I(file->f_mapping->host).  Keeping it as a separate TRACE_EVENT()
duplicates the event class, probe callback, and formatter in ntfs.ko.

Switching ntfs_file_fsync_exit to DEFINE_EVENT() and passing
NTFS_I(filp->f_mapping->host) at its sole call site in ntfs_file_fsync()
preserves the stream inode identity (since the local ni is reassigned to
the base inode for named streams) while removing the duplication.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214053715.1367=
049-1-dand_wu@163.com?part=3D3
