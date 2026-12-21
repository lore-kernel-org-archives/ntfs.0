Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816507;
	b=1STDOHIodW+Ac7/H0377TJW8DC8gUurhMioTsjLcXQF5Kut9vhld86a+yyqvkkhyWa7A
	 5z0cf3Eki/j7+UejVeuUd12HfL08Ozp3JDlcMGZluxHNFyFxS9BTuc9kHKrMVUCROLI25
	 98DzOq9uV/l19AVgxnHB1n7DomtIHwV2E5X2GQ9Uu6ts5oOCViAbvqthLx30KYiXXhRZL
	 vKmvZwvUsAHHSmI92O/pFL/AtPJz6Ciy2X+CriAhPMmw7IZ6bt5dHfKyBE0Jhshvthr0H
	 o4L5gCrQw7gq7+bqU//XWTb5ADd/JKW6TvpaNDuC9oAzbNNE2rTx6qiJ5l63/yGiP9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=76DQArhU2cnpCo7WlP8GGcl9aKn/3aVRR4g+qzzmPsc=;
	b=obsMYFmf67GdzVFzGjSrJt30lttupbKjAyh2GZm76Y9hGJiCV6AxjWw9etEux8DyFMax
	 qYOiiFVsSRxOnV4htgkaFVdp4lKMStIdYxgt0DkYQ0uvoSVPIEhmGz5fWn9xyGkC2xzbg
	 xHelACJGNZKFOai0bsJcFp98SjApCnfttN3/Gr5h3b9hx/HwVFbRkVBFyNlSwTFGS1xRC
	 KRpQkhK+cZaySjWPTVn9qk7LpDvOJXa61+OMntsogAnphVOy61ZvrgGxmIG+YOcFST7BL
	 4x3xwlFnJVntfJ6d5DPmmsqJt8BINlF//Twj3YxGorgAfXI6Y5LdyfcFUrqA9nuydxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iE9lR/oA";
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59813606A332
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 01:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59813606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iE9lR/oA
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-952e98a9400so108584085a.2
        for <ntfs@lists.linux.dev>; Sun, 20 Dec 2026 17:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816506; x=1798421306; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=76DQArhU2cnpCo7WlP8GGcl9aKn/3aVRR4g+qzzmPsc=;
        b=iE9lR/oAlD0qprFwBg04Ke92eVr+kRVPX5sY0pTzeY2g2dhpuGxy3K/yGrsEDC4/wx
         TpdxXxXmCHQHpTYdSj6fpeeYKD7yffrg6knYLQ1pXyp+JTAoey7b99c3WTr/inx6NWfo
         YDa5Gcks//L5jZZyOd2SuzzRXEMeSW4Pfb0wHACZDSHYe2jOyR3GhTLtI0P5TNfQVnB9
         zXEujpnqaf8bY7sNruVVVgjIRr1FCD2KsCoSzp9vCIA2w6vhFDf/iBK1QGV1GbszKDhI
         Xb4K5U9g74+jcCl3JVlwjbSAl42f7FedQIyIgKeOQpwy4cmeiRYz4k+LHdDtv4Yrl2Q3
         nA4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816506; x=1798421306;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=76DQArhU2cnpCo7WlP8GGcl9aKn/3aVRR4g+qzzmPsc=;
        b=FbLsF5trChRFa2DPMurv7DmJLOApYgFwMgPD+bt9HHP3qpPAJ1lxUEmvkgQ6xbm3pz
         1xGjcgKlTxLhR5qdNXBaBnG5K7cfQEGg21B/QaoWYeTBoIUJUjgi0sOrK6eE2MGiWmI9
         afJvKd74U1chyo2N/RUTxSrZPTjz8uE/qs47yQRcg4i80Gns8s8EJtSdhnpgZJGV6Rcb
         y5iE+xwp2OKPbs+StLeLgYnLVW5PdxZDPVvEepJd1q8a5YTYL7BQg0RfoWd84eb9f1Qe
         32jdcYCh2z4PbMIDc9UOCmbwXezA4BC4XtMurLH8JMeT/4T+loBWaHAjPBlqTXTTGNhu
         Kn7Q==
X-Forwarded-Encrypted: i=1; AL+hErEPzrysoU2h4F9D9EtdEzSlsBUIhbEP7HRSoCGAsfTHIlCdI9876CGpqlhfa6EN8QqvES2H@lists.linux.dev
X-Gm-Message-State: AB4q+uEInALMmRolsXlmcqUUmZooGLP8N8QoUI6vTrFyJXcbYvd1WV6c
	zK0MCIJwk/dnTXDTgg3rrZpB7YvCX0TP8RLArfo1208lnxN1tXAT/onG
X-Gm-Gg: AZFdTZeAqY934zV1SPLrq7Z/z0EG92y1YfNIrRX6b/A+Bb2D73TMUWpV/gtg2eR+DxY
	cJL6JsohTmkoNDbREjLYyPAvM9kck5B60EG70kVLhCGsv8mXjCRXjP7r7WHQBhNuaS8fxZjQwl+
	n+ten0vZqoOBCDbIq2Afo0ycSXjcd1CldDWuTFw5I2RI/jdW75xw2RDIw1/EgaziCZJGpBIa0dj
	P+kfrrkPWJkXa0YDCehbd8/BNlKKhPHPBlhBEVKDU64zlLOcRy5dl6pf+F/bambuIjdq2VGa8MD
	JTDn0ou916DYmRdpk6+3y/2TUeH1fCIv+D4sSrnT3Ifsojzs7MxFr6VSyH3UBPr8QYSlKTOLgBJ
	lNhhNWB1vNOMxmKQ5Vv/IeXctEZspJCMWU+S2TCjRf+k8nbYIXPMZgtz827CtbdZAeCntAbssjB
	8I6oOymWJX0Y5lwRshAhWlMLhIqGQcxArFvqc0PHtBCpZptms2E9R7Rhp11fODd+s04NPn1rFkX
	VyGMb+RC9qVTCgOVUy51f3R9qI0L4t5zmOxPcIDK3tpOAIJTYKYqJyRr3H5FtUe2mVmFqZTowf6
	y8k6xqHSwpJ1pqoFTnnV6PROutphdZCKLEBa1/xbYQT24mX+hh5ys0wL/ZwkjK8wUHu+j5wgeVW
	r0lrDHcYuq/jzjRVx8Iwws9GCI+bbLL/RBIY8zsG/IdBoIEgeYVvMrmT2mSbsvRrj3fDA+wNYMV
	AfNhAvfTn2InwnvhA0ag==
X-Received: by 2002:a05:620a:1310:b0:94c:9738:ee21 with SMTP id af79cd13be357-951ded560a0mr987901285a.72.1797816506257;
        Sun, 20 Dec 2026 17:28:26 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm335390485a.33.2026.12.20.17.28.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 17:28:25 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] ntfs: check the new name of a hard link against windows_names
Date: Sun, 20 Dec 2026 17:28:20 -0800
Message-Id: <20261221012820.74133-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

With the mount option windows_names, creating or renaming a file with a
name that Windows cannot use fails with -EINVAL.  ntfs_link() does not
call ntfs_check_bad_windows_name(), so a hard link can still get such a
name.  ntfs_unlink() does call it, so the name cannot be removed again
on that mount:

  # mount -t ntfs -o windows_names /dev/vda /mnt
  # touch /mnt/PRN
  touch: cannot touch '/mnt/PRN': Invalid argument
  # touch /mnt/good
  # ln /mnt/good /mnt/PRN
  # ls /mnt
  PRN
  good
  # rm /mnt/PRN
  rm: cannot remove '/mnt/PRN': Invalid argument

Check the new name in ntfs_link() as well.

Fixes: af0db57d4293 ("ntfs: update inode operations")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On ntfs-next (edf49e2d1190). Tested in QEMU (arm64) on a volume made by
mkntfs, mounted with windows_names: ln (link(2)) of a file, and
linkat(2) of an O_TMPFILE file through /proc/self/fd, to eight names
that the option refuses (PRN, con.txt, COM1, a:b, x|y, q?, "end." and a
name with a trailing space), in the root directory and in a
subdirectory, and to six names it allows.
Without the option the same links work as before. Also on a kernel
with KASAN and lockdep: no report.
Not changed here: with windows_names, ntfs_unlink() and ntfs_rmdir()
refuse to remove an existing file or directory that has such a name
(made on a mount without the option, or by another driver).
Found and written with the help of an AI coding assistant.

 fs/ntfs/namei.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ntfs/namei.c b/fs/ntfs/namei.c
index ca2d3baefcfd..db283f6917cf 100644
--- a/fs/ntfs/namei.c
+++ b/fs/ntfs/namei.c
@@ -1797,6 +1797,12 @@ static int ntfs_link(struct dentry *old_dentry, struct inode *dir,
 		return -ENOMEM;
 	}
 
+	err = ntfs_check_bad_windows_name(vol, uname, uname_len);
+	if (err) {
+		kmem_cache_free(ntfs_name_cache, uname);
+		return err;
+	}
+
 	ntfs_set_volume_flags(vol, VOLUME_IS_DIRTY);
 
 	ihold(vi);

base-commit: edf49e2d1190c50c0a1315cc1fc8171fee415648
-- 
2.39.3 (Apple Git-146)

