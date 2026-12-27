Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798413289;
	b=LjXgiLQVEPwKL/v90trVu+WuMWArc7+MRwA5MR2Yd24JXPbElVpht+msjWy8IjsThvxH
	 4VNDLjS8UrgNTr48tyK7S3lcOYUGI3IZocz92e6Q3VsdYfX1PZI4wl5Q7dHH0nZMfbqNN
	 yTyb45dnNMYdhSiDwKvYmwX9OuFlf45DWibzZyhUPb+0C/xhZwvW+2KAVf/jhw17V1xSD
	 hDpeL8OnhFapuPgMUtQ2U0ilcTUiiGwFe2t8GgaA2qVxnJswjHAEz5Uw9vsA8JQSOZl/l
	 E9VFeyUtmYtcGR6DPHeKLbaI12VTsabTkhq0yiu5CDcwL03N238hmdXuUOY28fWD2vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798413289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XHGrAggTFXsuKrq1BD8KuYbh9yleFnUz5DrEFGUGDlI=;
	b=3wJH0ZUzVN+BfT6erkOpXMUWD5D0AvL32L0f3lhsQ0ibUnOl6YFUko0TLlN+UQtVB8el
	 fbld9z0CtWiH6PZ2ae0nr6LqI+whDP0RfUcRuuz8v38hlLBrag7c8MQuQPoUStDoTpebv
	 J3n9Tw8H5YIEmmGnW2RxTXPt0wqGBIdv6+/vt19pRpMQ1bUyLb5SM8kWxW+P+xRcFdkRG
	 XlFQNE5wWpCnhOFRupKSYNvcHC9duVnrNidK86bpTrXMvEsmnkob4pKQ4nR3ASW0tdPAq
	 uWfVK1RVzpX2HDzUF38Nv+pY0/lAjPFxRETJfCv35ahrncvtkf0YuqEFUymvFptJvFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YkuozgKP;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8969D606A32A
	for <ntfs@lists.linux.dev>; Sun, 27 Dec 2026 23:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8969D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YkuozgKP
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ffcf1681so6262462c88.1
        for <ntfs@lists.linux.dev>; Sun, 27 Dec 2026 15:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798413288; x=1799018088; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XHGrAggTFXsuKrq1BD8KuYbh9yleFnUz5DrEFGUGDlI=;
        b=YkuozgKP0b/ratyiGvCcIJRuYdvJ3hTyRUDIDFr1l2D9Pgnri1c6uR66jPj0l3Atmt
         S/6Pbs7P1syMyikQ0ydDp/XNOPo6EcGYMptsEMyjRKPOrnX7649zSsVypziTKfRSG+8J
         ISVHtAwVemLiQpfSDnhhMqUKaaRT2T3j5PbJDuRqvJOhNxoS2EullSqoRUU0RixPaWh/
         o+abIlQuhChsYgTsdAeDWBvqFHW0Cug90HSyUe67yKmvAUXEobVcyqFdbMNq3qwqk8VW
         E51Wut67G7LvJo0Pq6usonzi883NenAcpZ/Gpg24LN1SPEBuyXXurSHGn1h0r9OcydPr
         p5xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798413288; x=1799018088;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XHGrAggTFXsuKrq1BD8KuYbh9yleFnUz5DrEFGUGDlI=;
        b=nXqhHVcsO6TyBfNJSF6iH9+MvcTskGjlQLBVOhPU5sOZ1Eb+vNs+Go28nFl2wd28JE
         pzGxdzoixMpQRzrfdh/OaWVuttTVmCM608y5q30VO2hnlpwXufU4jk7i2XQ0yWRq5dzg
         mz2/ShIGG0mkUgWOaKLlHZfRBE2CgpJR2W/oNAIAJ4tMzzwYJudJLmfAtWqBImrp7wYz
         v6sYyprqjwEUeXbovBL99pzmXAqmf60Jmzm4o0frlvRX4+pDBgEUAJPxPGzEUQjOTBLt
         hsQ8tTZKd6GvEP912prDp/EMwJ+faRgIC2zdNyOseFlwt/0IniYLA24zmDjVHgnZqxxg
         61qA==
X-Forwarded-Encrypted: i=1; AL+hErFqWxyyqLyQS7NbL7ms9Zl9nKoZa7IqyITPQiWpyEWQrOBL+TzwOyuQo3kBpY+Hxkd4R6hc@lists.linux.dev
X-Gm-Message-State: AB4q+uHGD/9dCaDH23HlAZ2Gx1zdzzOeDlpb+HdahmNSGUKYGQiPZLnR
	6QcpxOxc33P6gR9U5C9NIxVZycUsQ0oL/RB79ruLHiJG7yDxZB0mwgvF
X-Gm-Gg: AZFdTZfUiDb6NMYZTRgQdL/mrq4fnKW7M4HofJQvWiARvxdZDIxHTF0XhaZbbcRxIN+
	dkHFhG7Nen4bsYLs+lVcrCkEsnz4tuJPvQGTta89t3dXgoJSqDZJ+TLS5txdPXWrUOwe5wEFAHU
	LoIbFN3XQwzT9itwTnT2fb7vSD1zpS7/8NLzTQzMtCUTEdtf3WoYxSmIqP+Reir5kg5JREOtHlh
	GUxIJSlBcR7A/CQUACRGjQ8bDmPYgI2FGhk1CN/VoR1YrY3qkXQZS2bZSUJjYAt2T8GKNr2f0nq
	h4+/T4BfBtssDO+yZdbVvHQgAlsNe+0oP3pX19TuC8xSY4i9N/XX/YjSB4tSyJqel63oncdMazS
	A6yjwi4FVpewXK6F4MO5D53yJ8kndgzBW2tdKhINbG5cYNzsCgDE3IM7qIA9YRhgMOxGDy2molV
	IiFWSv8RQHQNZHXrmcg6CJt0LYoPW85XiLBe2qjLPWztZLiDcTfUJHat0QaWQFNo5cZanBwhV9/
	1rKtmujcDP6DKaq8GIrxzJ2qw9Ysd6JEztA7mdL6TukYOvqLZCnkj37VxO57AMycuz1ou2UWcBm
	HStwY4h2uGN260LH8kafRScHa0kCjimo1OV3kQww4jjj8hDKo3Loyuc1jSdigyLaanOnPzd7y3K
	GS87RKWpM7qew
X-Received: by 2002:a05:7022:29c:10b0:1b7:721e:ebd0 with SMTP id a92af1059eb24-1c9b8f0d56dmr16957503c88.16.1798413288306;
        Sun, 27 Dec 2026 15:14:48 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm81526873c88.0.2026.12.27.15.14.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:14:47 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: ntfs: rename() deadlocks against stream write and ftruncate() on named streams
Date: Mon, 28 Dec 2026 04:44:42 +0530
Message-ID: <20261227231442.1957353-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

With streams_interface=windows, an unprivileged user with write access
to a file and its directory can leave tasks stuck in D state on fs/ntfs.

A named stream operation holds the stream inode's i_rwsem and then takes
the base inode's i_rwsem. rename() between a file and its own stream
takes both through lock_two_nondirectories(), which orders them by
address, so it can take them the other way round.

Two paths reach it. Stream write (ioctl here):

  down_write_nested
  ntfs_stream_update_base_time+0x2a/0xf0
  ntfs_inode_attr_pwrite.cold
  ntfs_ioctl_stream

and ftruncate() on the stream:

  down_write_nested
  ntfs_stream_setattr+0x4d9/0x730
  notify_change
  do_truncate
  do_ftruncate

The other side in both cases:

  down_write_nested
  lock_two_nondirectories+0xcd/0x1c0
  vfs_rename
  filename_renameat2

To reproduce, run these two loops in parallel on one file, for a few
files at once:

  A: ioctl(fd_of_f, NTFS_IOC_STREAM_WRITE, name "s")
     or ftruncate(fd_of_"f:s", n)
  B: rename("f:s", "f")

On v7.4 the write variant hung in
6 of 6 runs and the ftruncate variant in 5 of 6, with the tasks still in
D state after SIGKILL. On ntfs-next (2e776dbff0f6) the write variant
hung in 1 of 6, I assume because of where the two inodes land.

Dropping the base inode lock from ntfs_stream_update_base_time() stops
the write variant (0 of 6 on v7.4), but the ftruncate variant still
hangs, because ntfs_stream_setattr() needs that lock for
notify_change(). So I have not sent a patch: the lock order between a
stream and its base looks like your call. I can test anything you
propose, and send the reproducer if useful.

Thanks,
Wahid
