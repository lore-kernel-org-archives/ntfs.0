Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227493;
	b=OzjX2agtoFxnKp5cBwP/Dx+qQ45Eyl4fjG54Xq4NgNmBHEP5jBHBxHNQmRJHQumWgnMu
	 51ewyPSWO9ROc2K/Vv98GhwGMl6Nih+mL9m6emESHSfKJjMZ7QoWHIAq6PrBiV7smntk8
	 p7VtnBPnKvuxpIjsHlsMwl1MeRWB3vowhJMN3VWOzDwvJeMeIb+UmEsNcH7M7OpUOJu0u
	 4Pl+1tWO1H8c82UywgxfyHeXAJUjzyRqD/014XUKGKvJtFheyFxNpv9IBON6y0s89LpeA
	 ro0cBHzf9XOPB4C9I2/F4IABsq7AGsnWRQgqfocOANjhFS5e9KDSv6PpJh9Dg0ggI+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227493;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0KFKCInPgE59lRWLdS65kZoFJ3c1OehuaHe43b14MFw=;
	b=1QjYMvbvOIIietHSiBbV82j+Ch22i5UD1bi0q4aBi88MI7VOZlX7bhErONoLHWEIn0UC
	 dB96PAZLh0yrR7/2Ht/Ttdw7A4UKPkKItGse16OFffI4VnX4qz+Luk/dQRA+E/bLQjCPc
	 w5vJbxZx24Q6aZqhepZmOJFOhv+PvmvcuSbVldQWD/3SEe08r/PlOgqAqsP4Y2QWjyHPJ
	 pBoPRO/p1uzFKZ5c+Z4BaU5fwMr1bTs53kN6EzVw3o3WcUtGtoSlDXHY6dw74QgLgvYNt
	 qyfWk3xPmKOefOm5HeB2WuLqIQwC/B7YgfahvhzuNoaDvs+Sl0UgvYwF773GawOU5UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3sfdnPb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08361606A31D
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 05:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3sfdnPb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C31061F00936;
	Mon, 14 Dec 2026 05:51:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797227492;
	bh=0KFKCInPgE59lRWLdS65kZoFJ3c1OehuaHe43b14MFw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M3sfdnPbORKNs2SMMnQgtLwLqCxnfzeVZiTSgsLAnw1IrRWBWMC6+jAEF3chu96kO
	 QDiiKUOE2OElojoVwhpdcWIj6XqTxoITDFf9TywxCsX3J5uBBCmPlRTfKptKzrzjj5
	 S0N++QTQB536MJHChmCntwtH08bcZJne7TTV1765qcaw87OsRTFf3rarirwLQaA7Eu
	 tweQQBE5GSUCXKMagysaaEgVe9cEYz2KRip5A+D8BkY/WIt9+zbP06qtI/8/+VSNea
	 s5EmlwWD1cBCAhCLsdLgS0loejgX296TFklEkzUtLd+HNKZ8FksPCQMqyIy88NXIL5
	 zKq4JXu4PkeLg==
Message-ID: <sashiko-outbox-267859@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/16] ntfs: trace LogFile checking and emptying
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dandan Wu" <dand_wu@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261214053715.1367049-14-dand_wu@163.com>
References: <20261214053715.1367049-1-dand_wu@163.com>
 <20261214053715.1367049-14-dand_wu@163.com>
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
Date: Mon, 14 Dec 2026 05:51:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: ntfs_check_logfile_class duplicates
  ntfs_volume_error_class
--

commit ed19a540441aed18d58f7a19735eec3eb22986b9
Author: Dandan Wu <wudandan@kylinos.cn>

ntfs: trace LogFile checking and emptying

This commit adds tracepoints to ntfs_check_logfile() and
ntfs_empty_logfile() to record their boolean outcomes as 0 or -EIO.

> diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
> index 68b0ef4b746ff..f2b43ef011715 100644
> --- a/fs/ntfs/ntfs_trace.h
> +++ b/fs/ntfs/ntfs_trace.h
> @@ -1360,6 +1360,32 @@ TRACE_EVENT(ntfs_volume_flags,
>  		 __entry->error)
>  );
> =20
> +DECLARE_EVENT_CLASS(ntfs_check_logfile_class,
> +	TP_PROTO(struct ntfs_volume *vol, bool success),
> +	TP_ARGS(vol, success),
> +	TP_STRUCT__entry(
> +		__field(dev_t, dev)
> +		__field(int, error)
> +	),
> +	TP_fast_assign(
> +		__entry->dev =3D vol->sb->s_dev;
> +		__entry->error =3D success ? 0 : -EIO;
> +	),
> +	TP_printk("dev %d:%d error %d",
> +		  MAJOR(__entry->dev), MINOR(__entry->dev),
> +		  __entry->error)
> +);
> +
> +DEFINE_EVENT(ntfs_check_logfile_class, ntfs_check_logfile,
> +	TP_PROTO(struct ntfs_volume *vol, bool success),
> +	TP_ARGS(vol, success)
> +);
> +
> +DEFINE_EVENT(ntfs_check_logfile_class, ntfs_empty_logfile,
> +	TP_PROTO(struct ntfs_volume *vol, bool success),
> +	TP_ARGS(vol, success)
> +);

[Severity: Low]
Can ntfs_check_logfile and ntfs_empty_logfile reuse the existing
ntfs_volume_error_class instead of adding ntfs_check_logfile_class?

ntfs_volume_error_class in fs/ntfs/ntfs_trace.h already has the same dev
and error fields and identical TP_printk output.  Defining a separate
event class only to map bool success to 0 or -EIO duplicates the generated
ftrace, perf, and BPF class callbacks and metadata in ntfs_trace.o.

Passing success ? 0 : -EIO at the two call sites in ntfs_check_logfile()
and ntfs_empty_logfile() lets both events use
DEFINE_EVENT(ntfs_volume_error_class, ...) directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214053715.1367=
049-1-dand_wu@163.com?part=3D13
