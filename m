Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784803;
	b=ibJn07liYGmP9PJJp6CQkB1mHySG0S0SetjON4Y7163wP6cQP5gj2iNsOA4hNI+4z3JI
	 FSyXjWAAjp5FfVWQs9w6SNzJ6gimWVcvu67tjlJJl/1W2+cPsiuVIt7pgg/i/l2wY0YV1
	 y6z+xbLpu991YS/Bae/X0m7WLKG16y1EDL2ciR/lQlE4RUWaVFvWGJXouzQ0M95eUGp7R
	 P965kR7vEJZYiE5z1tXG/OaO75GqSoiycQMjvVztn6kZWMYP1afJZZaaN3d/bA9z5urah
	 FNUefLvTg4ommE9RmutdKcwgNT/djRw+BRkjxHyF2yeVhX2x9EhO6Q1cNSxDUL5yBeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784803;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xpTlAVv24RJ6vra3MvKa0+4HW+SxgnDFYIRltnQPYt4=;
	b=IdTaUfaYY93VpAUQZGYMcw2mJsoi3245gH2auXG5KAV1RcuRz8Qtj61pMCP9vq1VruBC
	 c1B4QMkg6kl7YTIOUedNWQdvoHeftMxKQi10A/XB7rN7hM+V/YFEr5UmFFLjnaeNskoY2
	 w1pg7r+v6bxCVOmRsd6b6vLFUQr481aurr+Gkx2Fmklt4DEbEtCoXBET+cN4IFka9oquq
	 ds762LMUgAs6Aj1ABZjLp20VUd/aDqwXBqGlv4hcMNwGehIN4CzGxUSvfhKZmo83s4PC/
	 dd/IlbfW461Kj0aJ0TP+zT6TzYjdqABNf6t/G0NMlQpLP5LNoo+26WQH4KrdA8UZS9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjeJc8dB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE46606A32F
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjeJc8dB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1758D1F00936;
	Wed,  9 Dec 2026 02:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784803;
	bh=xpTlAVv24RJ6vra3MvKa0+4HW+SxgnDFYIRltnQPYt4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gjeJc8dBFJASe0+J/5lPzdr0cZPFIDC5V590iXqY1cV7WvXwIFgusHsEE3u487lAN
	 aJgrVa93qM8qvfWdjnev3YNA2hkHHVlbup1+KwBvHxr7SCSEy9xYkMEk5Ovrz2Mpkr
	 NilEfGiU1rV/+Yc8kJstvLwlm3VSeiCNJOIDdFMRYYgauiKGRzh43NAQJRR6i98sme
	 Hvkujw+SgRFhe5kn4lznlLbD6Ms6hRHjgWJ+FJL8WC/8IdmJjwHfX8NiHUOBW7rmGj
	 u0SjJv+qsfcYpmSYGy3BbZeCye2JsiNlCJOvgOv9rlpmjvagPeqgXiAzIeWap8vwzf
	 /9x4CYerkbiJg==
Message-ID: <sashiko-outbox-257925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/16] ntfs: trace volume synchronization, shutdown
 and errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dandan Wu" <dand_wu@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261209023610.1469006-13-dand_wu@163.com>
References: <20261209023610.1469006-1-dand_wu@163.com>
 <20261209023610.1469006-13-dand_wu@163.com>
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
Date: Wed, 09 Dec 2026 02:53:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: ntfs_write_volume_flags() emits trace event on hot no-op
  path
--

commit f8ff7119708ea2f6dd5536c9e5d90d43ebade1e0
Author: Dandan Wu <wudandan@kylinos.cn>

ntfs: trace volume synchronization, shutdown and errors

This commit adds tracepoints for volume sync_fs, shutdown, volume flag
updates, and error handling in NTFS.

> diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
> index 39ff56cecf621..8fa2f6e1e4e1e 100644
> --- a/fs/ntfs/super.c
> +++ b/fs/ntfs/super.c

[ ... ]

> @@ -517,12 +519,15 @@ static int ntfs_write_volume_flags(struct ntfs_volu=
me *vol,
>  done:
>  	mutex_unlock(&ni->mrec_lock);
>  	ntfs_debug("Done.");
> -	return 0;
> +	err =3D 0;
> +	goto trace_out;
>  put_unm_err_out:
>  	if (ctx)
>  		ntfs_attr_put_search_ctx(ctx);
>  	mutex_unlock(&ni->mrec_lock);
>  	ntfs_error(vol->sb, "Failed with error code %i.", -err);
> +trace_out:
> +	trace_ntfs_volume_flags(vol, set_bits, clear_bits, dirty_if_errors, err=
);
>  	return err;
>  }

[Severity: Low]
Should trace_ntfs_volume_flags() be skipped on the unchanged fast path?

In ntfs_write_volume_flags(), when vol->vol_flags already matches flags
the code jumps to done, which now routes to trace_out.  Once
VOLUME_IS_DIRTY is set, ntfs_file_write_iter() still calls
ntfs_set_volume_flags(vol, VOLUME_IS_DIRTY) on every write.

Because ntfs_volume_flags records only set_bits, clear_bits,
dirty_if_errors and error without old or new flags, no-op calls cannot
be distinguished or filtered from real flag transitions and can flood
the trace ring buffer when ntfs tracing is enabled.

Returning 0 directly when vol->vol_flags is unchanged would avoid this
per-write noise while still tracing actual flag changes and errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209023610.1469=
006-1-dand_wu@163.com?part=3D12
