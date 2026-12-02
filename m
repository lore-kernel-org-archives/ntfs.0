Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177697;
	b=fdUXCJhzxkWwO7pB3vGT/dv/bKxgHYyHpbE8sfzeVUYEnq/e/PToO1t99XfIZGTjwCXG
	 +aCES4t68bQDSriINUqmajIYkJPrPgeZPNeldqM0ZJx6UZeElHFQRjOhfbCXhcD/tAKzf
	 G/WY3QQhphBReAzvtJB77OmSPF2+w7MPblNeaf7Mm/Ef8p7BTU8snnzdHAIRijSgL+G1v
	 N+ofO1HfoeJ2kisnJYgnb9f6R93eEdlxTyDILJsYX4mVY9kfx5zIez2Q7zteH5f4lzqCq
	 l4qDhMTxsMKEwHzRER1nAxiLQmUSgkmNptpj2FNWiYi0DFBOww5+b+vIhswHeFnhkYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ws8zrmc1D3AvrL5Z3d+gt3dA+Te/FB267XVgc0r/5Dw=;
	b=PLiEdOMe9lfiP8qbwIphrih985MRBoYyTaahNo/f83f494g4Ccqf8Qjtnp/GqO3TWyBF
	 LXfUHGSJD6J8fhJc0kFd4xs1YHjTeKcvTcuepqgbdbh7abFeQsOC0E9AOmkBw3bvCBuSG
	 9AfjWUUbFJgqxyeSHdHNq3zB1FmUQ8qUt4Me82ZpQLRazZd7HAS3nnyTAdYDD9qDJQm/B
	 p22ppuNwoKd+uzPSTO+Ps88zjRsMmrPF/Bq4R0ydlvD6yJioDFZbVbkwC8ivQoMBU82Q3
	 AC8AhDtwYIQ7Q3xORYVvP2JGHoYUuvI0LpnN64o5gztCIuCY/KJN3F+p7yVF7QNuLiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+3PwB3U;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8B8606A31A
	for <ntfs@lists.linux.dev>; Wed,  2 Dec 2026 02:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD8B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+3PwB3U
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a05b210703so5875623b3a.0
        for <ntfs@lists.linux.dev>; Tue, 01 Dec 2026 18:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796177696; x=1796782496; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ws8zrmc1D3AvrL5Z3d+gt3dA+Te/FB267XVgc0r/5Dw=;
        b=J+3PwB3U6/eXlKfw7bJIXtS9wUYLtNdxK7xvjfxD2mKjGaOKP/5YeVA25filXBtrC6
         w4ZZOsBgu/zOLEkQnAxuqBkJh/mn+KoMtF/4xcBfTZeLYLXP8tthbzIlAI1rY1gInrAY
         /k7JfPkeIefQ/RqXxHxD7OfR0e0vQFK/oeBeTKMbNAzZwOarcg4AirFy2ztl/Gr1kYFA
         DPXhyO/5P/Mw3j4Xbdu+e0etuJbZ1xauOgxlMDuNE6fwVmbwno5LPD7JCXpuZVzB89w6
         MjRqIkqzY58iVrSnJdFuFg7v4cTLpwkbuccjCMIilWNVKE+ourUaAEyiPZ6hcHwhx+qf
         Xy9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796177696; x=1796782496;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ws8zrmc1D3AvrL5Z3d+gt3dA+Te/FB267XVgc0r/5Dw=;
        b=hxNww9/QGiqhWXChvMB+BYXxWFRLCB97sfkVxJXKl1R24CYLzPSHSd4ucdcsL6i3tx
         tG/Hq+qVOt84QNO7MRaShPYwf1pqe4xkuCViwtxK3XNLW4L9yK2qN1xsssp7m3xKrYDH
         nwyXtq2FsM4VRhrLGv8tXcY6fjXwQPIybY3WkExtYgy85/PlrkTO0O+WQoWqca9qah0y
         O5znHHZNGvaYtRUe/miAOtgwJ8GKLxjClBHiyGC7AE/jq6DnQLdhe9l05S6ymXmSUCXI
         KJUh58oUqixyfGr7D8lpwc+q/6UdZRPJDSiUdrw9aZGhThrzPfsQigFvz58Tnv9h7rD3
         xN1g==
X-Forwarded-Encrypted: i=1; AL+hErFzt0kdoyEPyTirsUk9wwFNrhOKWT8bEqZ3KargFN1Q46kk9QG4qqXGKkqH0+GPROc+BII+@lists.linux.dev
X-Gm-Message-State: APuU4Z+knotbE0OZjBmmOTlhIG7Ofq1HFq/XBS92XebvEr27NjSimkFs
	iIetgloDGg+khg0YnLhamqya4FXRjBiFm126vao3+5lEEg/OQ1+QLlKf
X-Gm-Gg: AZFdTZekM69bh9Sc+ibSdVeRhfp+cQbkxJsgGCMxgjUERIW2NDJq5k+mmq1BIERQItI
	qtdQ4rTH1oBZHLhMi4GBJUDRbP+TlOfS2dYXroMtUtPzsVRBKkmiXnw4Bw0eDLEa/FQxl064Vwh
	bB35OvD1eJYHFVPe9KWT5/pRhGqt068l/e66eXENvp3DM0hPR/y3u2mFvAtgioceeI7/lSeYJ/v
	Ed0qhBI+SNq5vv28csrOmDoykn9O1owc9BteTUeUE5IlJlCB69D/G3D/23pgvAXDY0m9Rrru3ZE
	mnCx+a2tZScjb8M4LXNzPQkmcRcC3iJ5mDXS3VaGZIEHnKcwP3CKvrXnr/y8oxJOnyVtWwv/NKc
	gYt98oF7WKR14E0RHgf171W17CGieFVLs460PihyAPl8kKIrG32hI4ldZ2drulfcfNIISAjAm3B
	L7wihw8bToVKyD7fVh+o9n9i9kJ2RiR7ixuBCiz6Ivpt6pEt+iKwA8eEaX3o4ko4/kr0umnG/SP
	oKyYaNgaCbyep7Fn2SrlkWc8cmeb/5/5cQzcFz/fjICvC182hV5oxOMs9lQSjfxTkwYVUSU+uXG
	Qv8KNyt9KxvDLsEOdQ==
X-Received: by 2002:a05:6a00:1c9d:b0:89e:33ba:54ce with SMTP id d2e1a72fcca58-8c87d1228bamr36146413b3a.46.1796177695935;
        Tue, 01 Dec 2026 18:14:55 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87392d408sm20711144b3a.44.2026.12.01.18.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:14:55 -0800 (PST)
Date: Wed, 2 Dec 2026 11:14:52 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Dandan Wu <dand_wu@163.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v1 00/18] ntfs: add local trace events for data and
 metadata paths
Message-ID: <aw9_HIivsEnt2yP8@hyunchul-PC02>
References: <20261201082724.1167008-1-dand_wu@163.com>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201082724.1167008-1-dand_wu@163.com>

On Tue, Dec 01, 2026 at 04:27:06PM +0800, Dandan Wu wrote:
> From: Dandan Wu <wudandan@kylinos.cn>
> 
> NTFS has no subsystem-specific trace events to connect file requests to
> attribute, directory-index and MFT activity. Generic iomap and writeback
> events do not distinguish attributes sharing an MFT record, and
> CONFIG_NTFS_DEBUG printk output is not a structured event interface.
> 
> Add 91 events covering data and metadata paths. Keep the definitions and
> instantiation in fs/ntfs, following XFS's local trace layout. The event
> categories are based on the XFS and ext4 trace headers in this base tree,
> adapted to NTFS's attribute/MFT/index model:

I think these events can be reduced. Many events duplicate iomap
tracepoints. For example, iomap_iter, iomap_readpage, and writeback
tracepoints already cover mappings and buffered I/O.

-- 
Thanks,
Hyunchul
