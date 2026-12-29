Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530628;
	b=kkVSaagx9TPFt5jpae5PBOv8zrB3TFFA+i/8cGZrJBsxEklFiQxArYZvB+C+s8QUqXCE
	 rBVmViFh/HJKJuJ6UjBTSYz3uPlA9u0MmuA9MfGpq7WmKix5Mhz4kT0fmHmJ8NhhpbMIk
	 ar/mMA1oYbEzCHzku5W87QbxLQTL3zpZXwHOOxqSs7d2HDhsXX1TSED2XzFvXCLsIKrfn
	 Bym3AJgWyvcO9hPJ9ymO0gaKQ57M3iOPDeFj/53xllsLAxSXN06edjSHYBsBhVnXMJPxU
	 y1pEYAcF4oolwXfxiFdSk9M5dQwvAWbL+Y0cftmt7e0t2aJJbRu6IeDImX5iAHuhfSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530628;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=fVLURMs1Kv2aQNr5e2xGEsoszzKlxgS8238CoNeglrg=;
	b=FRZyACpQAJ5C33cNf/552QLE9hv1T/UACsr+800eDpsgx7CHyhp7OA+FSUASR2jNMjTo
	 1vZykbdm3XmmK+rTQB24NPLzosL5c03eA4JE/AG8uQCrXNZMNt+1sWuXh52KK3tqEaAbt
	 0SzbQi3AfTpjwwI1YaroPbyUJln/Za594uJh5qLPmA7NE6Zcp5diYM+Qk0PVH7BFkxBPQ
	 w5l/f4GhQzJbhc1/CZMMW1e67nz52+QmZjjH/L0IPyZ7UDKhkktxgc8qv41TthKd6CktR
	 3LxajEgFdwSjw8r8qoJzgd/lUS5Kb8hL9ld0p9JEFkff6JA6LIsuUE88stBE7vAIRMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CP+W0rgu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D324D606A31F
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 07:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CP+W0rgu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8258F1F000DA
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 07:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798530628;
	bh=fVLURMs1Kv2aQNr5e2xGEsoszzKlxgS8238CoNeglrg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CP+W0rgu07ErzjuSvgAYt15L2/cE2zH0hId9qZFsRIpyY+6VkNgSXVQ/DpC7owj+e
	 rMx0V/0IJqi7nCZuhfgk6nPl1/xOwynAXjTDmriz06YEzwpTpFm7bOjmb6//Pfy/Hn
	 Cx1ZDPwXIMsvlvwIJKFfiRTQ/lhLaOfrhPpFNxthnb067zDWzh4nJq5XVBJ3h7MQoC
	 gY9KIf84zjmV/l+kwfOl9QH/gMPOS3vyny5FSdtvOV7rQ9YALGvQgkCzWGAy7cX4Hl
	 ZP6lI3sAjLTKigUVcV9WY0EuMVc31vZ/U5NABTJV9h30mGt8qvQ/+fSRcbsY9IissA
	 amczrdIRQ2w6A==
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so3946829a12.2
        for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 23:50:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGaIU2foXLrL3XzdQcxetK41x3ICJCPKeEdxEstiCpsMgZf12ARepwgLGQSJjNqcCtQ3I40@lists.linux.dev
X-Gm-Message-State: AB4q+uEoMcGZoe2R5e2h9rZSFVrbMW8Wd/AOsMkirWV79UbqbBZ5ASRg
	p/V4HXyiBMnkzL+5pr0RNIqSThW30dxs5m4juwCvhm/1lOj2Yof43R1KPdsdkxLAs7Qhbxdh7TG
	VuOssDJgjU4yAvgh1rPEfTL/mXQiLYpI=
X-Received: by 2002:a05:6402:3643:b0:6d2:5323:921e with SMTP id
 4fb4d7f45d1cf-6d300084ebamr10453692a12.39.1798530627210; Mon, 28 Dec 2026
 23:50:27 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261225222005.493135-1-rich.varone271@gmail.com>
In-Reply-To: <20261225222005.493135-1-rich.varone271@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 29 Dec 2026 16:50:14 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_1KYeCCUMQdPcac_enZDMd1N59_PJDJkigaFEjOKazOA@mail.gmail.com>
X-Gm-Features: Aa3M54rpHI-DK91r8al-ykTurgA8cTHx5xczTKXpFGzw5sfq89etly-HGljVq08
Message-ID: <CAKYAXd_1KYeCCUMQdPcac_enZDMd1N59_PJDJkigaFEjOKazOA@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: correct a wrong link count when reading an inode
To: Richard Varone <rich.varone271@gmail.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ntfs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

> @@ -617,7 +621,7 @@ static int ntfs_is_extended_system_file(struct ntfs_attr_search_ctx *ctx)
>                 struct attr_record *attr = ctx->attr;
>                 u8 *p, *p2;
>
> -               nr_links--;
> +               (*nr_names)++;
Can't we count the same $FILE_NAME twice if $ATTRIBUTE_LIST has
duplicate entries? That could let rmdir() succeed on non-empty
directories.

> @@ -985,12 +978,34 @@ static int ntfs_read_locked_inode(struct inode *vi)
>
>         /* Classify $Extend children regardless of their data or index layout. */
>         if (ni->mft_no >= FILE_first_user) {
> -               err = ntfs_is_extended_system_file(ctx);
> +               err = ntfs_is_extended_system_file(ctx, &nr_names);
>                 if (err < 0)
>                         goto unm_err_out;
> -               if (err > 0)
> +               if (err > 0) {
>                         NInoSetExtendSys(ni);
> +               } else if (!nr_names) {
> +                       ntfs_error(vi->i_sb, "Inode has no $FILE_NAME attribute.");
> +                       err = -EIO;
> +                       goto unm_err_out;
> +               } else if (le16_to_cpu(m->link_count) != nr_names) {
> +                       /*
> +                        * Correct the link count in memory only. The mft record
> +                        * is not marked dirty for this, so the disk gets the
> +                        * new count when the record is next written.
> +                        */
> +                       ntfs_debug("Correcting link count of inode 0x%llx from %u to %u.",
> +                                  ni->mft_no, le16_to_cpu(m->link_count),
> +                                  nr_names);
> +                       m->link_count = cpu_to_le16(nr_names);
If $ATTRIBUTE_LIST is missing one of two hard links, unlinking the
other could free the file. Can we keep returning -EIO on mismatches
when NInoAttrList(ni) is set?

Thanks.
