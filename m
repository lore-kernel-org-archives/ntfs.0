Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990761;
	b=fvy1qq7LZ05ZRbcO3NUEO57TmJt3lm2ezqZi++BNDO3vr8b+odTCfpJ9b4uwnM0MS0Xy
	 qxufo4PqmDIeKLIC8+4B81XYAn4cM5zSexMy+ye2YoODxwC36Q0mCdU8q5lq+q+jvXsSw
	 iw/BqqugBww4nGBtUqhdXN62ZLbatVQs33Dw8XPhuhxyIHkmaAF37vFuOjrEOsQL2PJZ/
	 vMbuDY4KIByqcN3ym9uZITbT+h2mRadqsDzDHzZqprVJTaeZSoDtucyY9RHQXhACMlLwk
	 ZxSFT1mKjRzZRxK3l/z//OigSkJuQmvtYSAfak/6UT5sZ75NDdazSZf/Nn2HYttb3oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4OSHuIDZIXHUDZgDi0yc6Ehz7qr408bvHa2crHssIT4=;
	b=F9Dvt0x4RlJS7d8khyO+ApjDDO9xUZ1joE1+6b78yQYls0MCsnGTT5gHntdsJHhv2CJt
	 bA4bjUtSQby036+sMOZtQaSXSnWCWFN9ymV7n5Zy5n47HN0qNIuBrtPy5y0diQP2FmF6B
	 rCdIpX2vWNaXQSP8pSjeI6jQPxFJCl1ytg5loWKcoOPISyvrYUOAUZ+qCzu9961wkna6+
	 vvkmI3RRfIa+iiXifErtXdlgvkatAAsq99xXu91dnUnoqps+97v1ucTBA71kqZn9i0cie
	 /l5Nr/YyzykIOQL1fJl5rO2hS6b5iS36rTjveOcUGpTEKrRrZmb5EOg9Owyuw0sWEXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3Xdqsmg;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E1E606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 01:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E1E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3Xdqsmg
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f7763c26e0so5225485ad.0
        for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 17:52:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797990760; x=1798595560; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4OSHuIDZIXHUDZgDi0yc6Ehz7qr408bvHa2crHssIT4=;
        b=J3Xdqsmg2NRclOAm+38Myb+JRT5iHi+et9lmDx0SBaBs1JiqbRvlMK1rW91q0C3ubg
         NoUu84au3Vr5mJoWXteRN6MNdpzOhpQKV8h1fH2KdMNP8KNhggH+oCQjOgDUhcYey+eo
         30MH0LCKa8cotwCNOfeNYVI/Z7yukORAPrbXpb/MuhqXIZnPg7V0RX8tQMKAS2hS51wt
         eq3HsAfgB0pgHdtMdG+hSMWrYGLWg/u/CbVPHQ5Fbtd5KBe43IVWSxXUq0dhoswR0kwe
         nZ+JSTxXeCfftdNxM8w88Ftdser6dIKov+yPCJS6Ty3OUvtdNKTcyyUujit/GU6yc1mt
         IMjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797990760; x=1798595560;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4OSHuIDZIXHUDZgDi0yc6Ehz7qr408bvHa2crHssIT4=;
        b=V9z8pTN6t2cGzE5fp7yNY/RsdGQSPe6AhjjUqhRXuxwOsNfoAz+sT7CqIUHiLgZNhb
         XEjbESUMNKTDoMrqAuSDcFV7mMephTmB5U7R5wubI1VIvSeZblLkdlGDrCS2PKoCc+Od
         w4AhYMcr0IE541xq6Im3Fq3nru8GzZmaEB1L011+CKkPa/rj8hPOg615HSh+W0xscH5v
         /gUMvjwiL5PjZv8+Szpzsy+5RILdDKT8xuHT/BxUPFmXopu/Gre6j6iroyUONgLTGIMP
         elRhwuZ/7Y5lw1ju/yMTbcoxPAHe7S84i/ORn9KQrXE768aEWbFX/48Uaxr7cW+kY5KL
         UNhQ==
X-Forwarded-Encrypted: i=1; AL+hErE18clTLCMtkRi9Fz9CD0MnerRjYa9fsfe8fFDPGiVY2i1T9QaHMFpwD3FRSJSVM/rtHdaw@lists.linux.dev
X-Gm-Message-State: AB4q+uGG+YxewgAFYUhbygWRQz9jdg3cfTrWnqFkVF9Pw7NvsySrBKFz
	+sVBCgGjts/qUHdG27QWN84k4JOrnoH76NQO7pv+PWvUZ/27QAfnsJVf
X-Gm-Gg: AZFdTZekPD2k1FH82C5BHhkhl5gqsMkxGK6meCYShScpCSNopTU3jwo0H4bsFEAeLJw
	IWj918e++KeTg3V5VNd9rhOFv+yMY1CI9FAUSAY8azoQzTIe3J34U/f3cb8X3RZ9XNMQ9+YKIKk
	EwtbaieBxQCG3k8YCNbu9fygTiY+2p05I3XfKdKBi1mJBh/Ntsjy+r/Nk8zdM/kz+d9/kOjF1vm
	1vTiplKB83D5y7Jv709nYxUH+/ilt1g/8toDtXPGOXr9e/xBy8sYxUwP2WA/YQ0KfPBiSktxdxI
	SGENcnB0+bzZMo5JPHndZkuwR6PSw6j3pDqEbaPt+fYJSCW+9u9K6U8R3MX0PJIvOIvRB6A4Ujb
	zioEEiiupVT8VwdX8rj97Vep5x3Ari8brRNOmDjW2uZLyNf7y2G2ZUlyCKIvinX+xfC9OIJsQTy
	8fATDNgvS5rNzMTn0Tl+Jb4TTtQuibE2fMww8vDsBwBSh46Q1UCZysbBtTxPqn/quAGaWwwuR2y
	9ESvpBofcQgupLNhLFZFBNCqnBYNue/Vb3uzLHXkey9Z9mCgcbBQryKaLsDYOxvBGYM+PMKKrcu
	4WGhVCanxRWZy4Y65sVxtlBs595x2PqddEfKMSQlBXcRQtI+4jHG9I3f0FsIIYhlivz1fs8itZ4
	i9cHM
X-Received: by 2002:a17:902:e805:b0:2f5:358a:79b5 with SMTP id d9443c01a7336-2f7720fd60emr37361325ad.3.1797990760202;
        Tue, 22 Dec 2026 17:52:40 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8aasm9264936b3a.19.2026.12.22.17.52.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:52:39 -0800 (PST)
Date: Wed, 23 Dec 2026 10:52:37 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Kyungjae Lee <holyting07@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, liubaolin@kylinos.cn,
	ntfs@lists.linux.dev
Subject: Re: [PATCH] ntfs: make the attribute resident under the runlist lock
 in collapse range
Message-ID: <ayspZdwpI-7OzqOF@hyunchul-PC01>
References: <20261222112508.3098685-1-holyting07@gmail.com>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222112508.3098685-1-holyting07@gmail.com>

On Tue, Dec 22, 2026 at 08:25:08PM +0900, Kyungjae Lee wrote:
> When a collapse range removes all clusters of a non-resident attribute,
> ntfs_non_resident_attr_collapse_range() drops ni->runlist.lock and then
> calls ntfs_attr_make_resident(). ntfs_attr_make_resident() walks the
> runlist in ntfs_cluster_free(), which expects it to be locked for
> writing, and then frees ni->runlist.rl and clears it.
> 
> FIEMAP does not take the inode lock. ntfs_read_iomap_begin_non_resident()
> takes only the runlist lock, and maps and merges runlist fragments under
> it. FIEMAP on the same file while collapse range makes the attribute
> resident therefore uses the runlist array after it was freed, frees it a
> second time when it merges a fragment, or dereferences ni->runlist.rl
> after it was cleared. It can also map the collapsed clusters back in
> while the attribute record still holds the old mapping pairs.
> 
> Keep the runlist lock held from the runlist update until
> ntfs_attr_make_resident() has returned.
> 
> The problem was found with an AI assistant, and the fix and this
> changelog were written with the same assistant. Tested under QEMU on
> x86_64: with the change, FIEMAP running against repeated whole-file
> collapse ranges gives no KASAN or lockdep report.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Kyungjae Lee <holyting07@gmail.com>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

--
Thanks,
Hyunchul Lee
