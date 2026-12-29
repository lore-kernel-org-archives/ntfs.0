Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520046;
	b=fukOx49Jpwl5wDK89bFNwa1XwsCmC+IMc7Dvf7iCmEFiEKJF1VLC8qWh212o5Lc8OB0c
	 utuDMLv3hbI836V/ueOfv4XyKI8COd2027ijAr9gJDLBqyD7EzaAlwnLt6994ir52tFHh
	 RVDHr8tpDAFzHhp/ys9H4A93ZBIuPX871EDhhYwOm1AyMjBG0LTRuGnBlPTFuTUQbi4xN
	 vt0pf8p2th0C+a44n8PBW22MSfcIUAftNt04J7xhhlQ1Hf0eGz/th+8qJF1/BqE9SnONE
	 VuTF5af3LmMD4iMCIa+6KYPu9dXIxmkahkrb4DUwG9rm6rGMB5/YB0ga6fltHWx/Xog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aFce+ZV9w/ETC7nA1eMlXHrWa0jtslPnGkxfZwGRu74=;
	b=hS21aenZO/xaathmUmlBMhTkwbgaH3U/TKzQRzCCKs6NFmwTBXOcRMkWR+quIp5LYYwg
	 TIBhpahNYWxPl3ieptAFD4tsQb7POb/i0gI/6m/PNetZj2RMA1yPjsv/CHWGCKmkGeb9L
	 FcD3HjAebjVycEe9PbxjGiQaBHoNcWVyv2ME0hiH0/krj+TPALdASPNsGkeGpVJcPYLU2
	 EtXYLAJp3Lg33Vd6ix+9AFtHz3cuZTu4ZZyINN7otHLF5PisPcgzqRdRfQATjEbTLC0YF
	 BwTZLWbj/DNCpSfc5FuOgIuUmNzGZ1hqSvkHpS7cvwm6qUOmplpceFvXYJgnnXxu71Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sHXi/vIC";
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2C1606A31F
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 04:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E2C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHXi/vIC
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so2807250b3a.2
        for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 20:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798520045; x=1799124845; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aFce+ZV9w/ETC7nA1eMlXHrWa0jtslPnGkxfZwGRu74=;
        b=sHXi/vIC3aisTuqqkorobh1GuaUdM2cxqvqivXLKfPn+JkMb82g127E1+5mn0wCdSC
         /YYOxIm+uh0UXMQoBNOzSswQ5YXmI1IbTXxYUdCMstZI5uulUEQOEWjKWHMXsDJnhNjG
         ZrTubw+UqU6tiz1EsAuFTkLdfb4F1F75Rz39TB6RSvFZFOxoeEMKjDU2ZJ/T7ON0DXTP
         KrNCpxROPs7gZn3KUAFy823un+Ro2QT+WSAETbWCfruQzW+J7PbiluQiDrWXv65glAhU
         cb+DTWEoUQ7DYV+ZhV0ZoXEWAEInyZ0or5GO4nofzT1W+tOw/tyt8GOBziYBmPJBWvsz
         +Azg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798520045; x=1799124845;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aFce+ZV9w/ETC7nA1eMlXHrWa0jtslPnGkxfZwGRu74=;
        b=z4OLjvpPAtWe7ppntIIZ7x21c6+1Uc8r55LRawZYzJfv7lliBZbOK4QUb+pvrR8qEw
         G2flgYeTmr5fDJ6P7wbmrtFCdihmxgibxhfDXv7Ybor1+3Fxn2c6btBoemohsC89U7U6
         SypRpr3Ct5CtSDkjxJhR+J5pUT46ihAIPXFgjR9+ep0YxZarN0n/3Xn3FPgWL594pCKk
         z3kfu5HPf5al8X1QKVVJUzy61o3dqAXkDLji7uA1J+a7iu1XovzEs6qnh2uNenHWi50B
         0tvcAQKyz2RdDegvsJ5ZF+CsUTHOJYUqmdGr0TsCaauAHI0+TUlWU0msSxyulgBmF0mX
         rQ2w==
X-Forwarded-Encrypted: i=1; AL+hErEpbFqjBp9wQPtLtN2ndPDdAdP7bMKVf48pZVz3GQYa+WoZywrBgrdbeQCgd+gpxqRuiJbl@lists.linux.dev
X-Gm-Message-State: AB4q+uGxT8/enOZKAdWpkWRDD9ZHK3iC/0XxIO53uC9GTlkdkeapqwQn
	ZJfWWU+kPaGn40DCDufvR+/Q1xqaC11CcRsT6y/P0cRyI8cdo6jqlDzZ
X-Gm-Gg: AZFdTZeZzXecjbY0ISyWM0SzbY4coT5cmXOa9LfLwqf0afEPwmV5rBo3WhWx7ctqpm/
	gPR4A7JKMTSvdsnGzLqsj68+rYquygab4DDga/f0/OfemU7ViQTlxR2y8Lu6/oV2B8t8CU1ydHT
	IloQSJtfwqzYz8v4iwJstEcahlEIRsnmJV6vXOSYHNi7+1jueLSmaUiSJKCTKqUJnMKhIZgC0xu
	ECA15RV8BC1fZdeZMKeuLLYmk07p9alThuwJREdeQbXwT58xe45nbIYzqokYMTxoJu8XpVPvvGn
	2HIGg+dKT0yI94rOnGDgjx3b3IM8kz2JkbbnE28QFxmWCv1INz97Pg5E/LKEDXwH26I/+DA6UNe
	yDxLcrPKX7b7wKIFObjzfPNVKbmbDnrLb0FNjSRG9b/aP6ReErDJ5o+IXk3C/1e616spCKBLFCD
	kU1UqvCP9pvVoLk1qTTFbxSzIXl/RaSmm3r+cXg2Z8t3ObC5tXU+FF+NBEOIwB3X8k4aGSv1Pzg
	xri7bToiAS5Jl0Ch29l016XIBhnoKb46e4dXugkxAr0vFAHKo9RJGjEOqwTPra3QtIZ8WbDguUN
	OgbmjTyLnEx5UHYn4HRdI7TupVw2Jv76Jf60LZdN/4ZsN4wAi9R4otgOmvFA+cxgg+eaOdY0lWO
	RLEeEKg==
X-Received: by 2002:a17:90b:39cf:b0:3b3:ba43:54c3 with SMTP id 98e67ed59e1d1-3bbbb4672camr14863414a91.33.1798520044774;
        Mon, 28 Dec 2026 20:54:04 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fd41sm21093711b3a.50.2026.12.28.20.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:54:04 -0800 (PST)
Date: Tue, 29 Dec 2026 13:54:01 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Wahid Khan <wahidzk0091@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] ntfs: use ntfs_index_iget() for index allocations in
 fsync
Message-ID: <azM86VzeMFXLs5dM@hyunchul-PC01>
References: <20261228055344.2084116-2-wahidzk0091@gmail.com>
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
In-Reply-To: <20261228055344.2084116-2-wahidzk0091@gmail.com>

On Mon, Dec 28, 2026 at 11:23:44AM +0530, Wahid Khan wrote:
> ntfs_file_fsync() walks every non-resident attribute of the base inode
> and gets each one with ntfs_attr_iget(). A named stream of a directory
> uses the same file operations, so fsync() on it walks the directory's
> attributes, including $INDEX_ALLOCATION, which must not be passed to
> ntfs_attr_iget():
> 
>   WARNING: fs/ntfs/inode.c:258 at ntfs_attr_iget+0x1260/0x31d0
>   Call Trace:
>    ntfs_file_fsync+0x576/0x1290
>    vfs_fsync_range+0x1ab/0x2e0
>    do_fsync+0x42/0xa0
>    __x64_sys_fsync+0x32/0x50
> 
>   ntfs: (device loop0): ntfs_read_locked_attr_inode(): Failed with error
>   code -5 while reading attribute inode (mft_no 0x42, type 0x0, name_len
>   4).  Marking corrupt inode and base inode 0x42 as bad.  Run chkdsk.
> 
> The volume is healthy, but it gets flagged with errors. With
> streams_interface=windows and errors=remount-ro, an unprivileged user
> with write access to a directory can turn the mount read-only:
> 
>   open("dir:s", O_CREAT | O_RDWR), write(), fsync()
> 
> Use ntfs_index_iget() for index allocation attributes.
> 
> Fixes: ae6985a0d20d ("ntfs: flush sibling attribute mappings during stream fsync")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

--
Thanks,
Hyunchul Lee
