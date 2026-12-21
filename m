Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847552;
	b=u+o28qRZXsJ0dx0fLUwaWx9qZ2lk75Dh50Y1PBjXCmmg5SURlhBwxd+jumBmJ61qjaS3
	 XRdMSWe5K4qa6sRGEgtTyHWtcN4qqxHToZwOU7Z4wGN+Dm9qeHJNU/20Ve69DaDTIw2+J
	 7NOJxA2nEoTxme6FEhKMoO5OtWIBua4R2bs11PugK8UzXwO8dwf96i1XsR1tQv0CssEGm
	 Uh1kGB4QCZ7E9+FRkF2RdaCL5sQmyUJd09PQtjS9Jy+IhPT36tqFRBV0Ov8B3RxXnYKCM
	 60tsZCTkEU2Bab+zmkKEPtftN543OOcPzzYGUQk1t/vYcDi86cuIy7OQGNNX3MPVoGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847552;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F2o2Xd0/kf/O0oSdwLP5c11me88kl5Y65EJ/jvJgnjI=;
	b=MrG3Mjh8qF0ZC+w6iepkHsiyHjbeWeIWMbMbwR9CoyXMB0r9cGnhGqduJZacBz/wqDW6
	 1zPfbJDaF9NxXi0oQVYs930+Js75Esh04W2YwOI1BbYmcweOdnNMQX/MOeaYHXhzDAIOO
	 80ZmKVVWL+JyW5/9UX/cdcBvtrPJVmK+fJi9F5CV4Z+4hZuYO+TvKt18um6jN98fSsvZE
	 zbj8JFhuYn+Af5envfnJ60eUmHgWNOWiCfQXbRHyIEs9qA6WQAWkF4uAnc8x8JdbKVheX
	 Qdgy6LSp8JffbsDZ2EDdmOvEfyjjmb7snXZU11Wv/ZveapVHsSWD0k9IUXHaFhex60A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRtPhuwY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2236B606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 10:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRtPhuwY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E02FB1F000D9;
	Mon, 21 Dec 2026 10:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847552;
	bh=F2o2Xd0/kf/O0oSdwLP5c11me88kl5Y65EJ/jvJgnjI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eRtPhuwY/loBPdgLHDQo6rU0zJ2MPnoig3/IXwgkmNW9qKsVoVtPGqKlX1Z6MIjrZ
	 0CrSEuYPudzo56myfeagA1GUaI6roe5cgz4WJxXDd4ckHM0CTWqJBmDiSjbsW265zO
	 9IsI170sDBl5yRnv0ZhaIesLIXnLLqozAV7IvitLdDAdsxOTTSHgnFoFih+SoiCKn/
	 kT7T0DW4gUvWetspmwWt9HA+RLmOvrrJj7w4d5C/MzSs2cmiBcvlqhU85iGDpkO44f
	 EA1jzfmJ33ZuALCXQsCDHsNwcVEf5S34t7kbqJp/jy0xRLQiJXcJxFjYNa+STDnWSO
	 hl5obC0BAVC2Q==
Message-ID: <sashiko-outbox-281414@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 12/16] ntfs: trace volume synchronization, shutdown
 and errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dandan Wu" <dand_wu@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221095207.2997647-13-dand_wu@163.com>
References: <20261221095207.2997647-1-dand_wu@163.com>
 <20261221095207.2997647-13-dand_wu@163.com>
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
Date: Mon, 21 Dec 2026 10:05:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: embedded newlines in trace_ntfs_error() format string
  output
--

commit 6ec03a4eec5999be75579dca7702f5e17d680eca
Author: Dandan Wu <wudandan@kylinos.cn>

ntfs: trace volume synchronization, shutdown and errors

This commit adds tracepoints for volume sync_fs, shutdown, volume flag
updates, and error reporting in ntfs.

> diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
> index 79fb552886ca8..fbe973e419808 100644
> --- a/fs/ntfs/ntfs_trace.h
> +++ b/fs/ntfs/ntfs_trace.h
> @@ -1252,6 +1252,113 @@ TRACE_EVENT(ntfs_compress_write_block,

[ ... ]

> +TRACE_EVENT(ntfs_error,
> +	TP_PROTO(const struct super_block *sb, const char *function,
> +		 const char *fmt),
> +	TP_ARGS(sb, function, fmt),
> +	TP_STRUCT__entry(
> +		__field(dev_t, dev)
> +		__field(unsigned int, on_errors)
> +		__string(function, function)
> +		__string(format, fmt)
> +		__field(bool, readonly)
> +	),
> +	TP_fast_assign(
> +		const struct ntfs_volume *vol =3D sb ? sb->s_fs_info : NULL;
> +
> +		__entry->dev =3D sb ? sb->s_dev : 0;
> +		__entry->on_errors =3D vol ? vol->on_errors : 0;
> +		__entry->readonly =3D sb ? sb_rdonly(sb) : false;
> +		__assign_str(function);
> +		__assign_str(format);
> +	),
> +	TP_printk("dev %d:%d on_errors 0x%x readonly %d function %s format %s",
> +		  MAJOR(__entry->dev), MINOR(__entry->dev),
> +		  __entry->on_errors, __entry->readonly,
> +		  __get_str(function), __get_str(format))
> +);

[Severity: Low]
Can recording fmt verbatim here emit blank lines into the trace output?

__ntfs_error() passes fmt directly to trace_ntfs_error(), and many
ntfs_error() callers (such as ntfs_mft_record_check()) pass format strings
ending with a newline.  Since TP_printk() appends its own newline, those
events emit blank lines and break line-oriented tracefs parsers.

Stripping trailing newlines when recording fmt (for example with
__string_len()) would keep every ntfs_error event on a single line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221095207.2997=
647-1-dand_wu@163.com?part=3D12
