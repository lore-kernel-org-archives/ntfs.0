Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797915996;
	b=FxOd1nfhSHtxh5NBRIi14Pe8BP6LzFo57yOW8FnCWO9CLmSjoKVDcVe/G2t3OpMAINMO
	 N2G3+6NqBI79jocgln+Kus102cSFJvn4AllFc/UVzBd7OLRtOzITt24ykeouPDiUjF32k
	 Sf/eExXG+K2s9QHzwImXMly/xC4EPSs9Q0EBIJi3C05pLdfhUsPDMstK08xf2rghBf7wt
	 saBlbp52OEi7/ABCICBj15Jpl351nxh9ujb+Xz7ZZ6JA3uLTbmlXH8yJ3GVLHIvXMsOXG
	 DO1YFwFmO445lA0tOSMxUCYgp+n+EgeBcRM/3of6HAW7nQzH+yaivgsYre4Ss+T/jyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=MBjUEcUK+HurygwJ6WdrLcjJcdqvUyaShbuPyDpWdu8=;
	b=U3TSwRCryHEUfvkdjNSh3gTk8LZnoBJSu7cOBE4Z7jCPovvhIfyrpn+fcir4BtO1VSvq
	 o0sFfp0W0KZhA6xp1pMmtcovjObiwKOyEPZRqfbGe+kAo69zSKs8iSJUaX8u6hG5e+BId
	 JWnnhXGFHjTNRk5OfREiiCooxmAR4jBbpvxB0e+EZccn0aCvRAwGL6Z2QipKJWvHzKwdv
	 sCWhxOz4/rwVUVU1ShpcGTeRDyZifFIBRVlKqCh5V+AZi5c6UU2slylgSPVHD2uN9Pega
	 wNuaVkoIp/0Ui5rXgLDCTGV0yfjwkpB6xHAvbfjaYEtTs1yOWdL7hGdVksfRdYA4acg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QfwLIfbB;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E09606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 05:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QfwLIfbB
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so211698b3a.3
        for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 21:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797915995; x=1798520795; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MBjUEcUK+HurygwJ6WdrLcjJcdqvUyaShbuPyDpWdu8=;
        b=QfwLIfbBbcgu0ED2fxKJo12a2dJlQOlN7KJGPODE7C+qrePB9vVieHRAYoMioeeY9+
         o6Kv9RnpV+qqy5k7f4ruxSrJYS1bqJMkQprqFK2nk/DrrmTKSs+ejfcs0iMOBZC5KLt2
         ZTCPKza+NB7m9mt/6znKD5eOqI2dgOieEYNVj6oQbFhKaMDr2zRDfQgN0naGUehZQxdh
         3SHFBpXz/gi3cTmLd7LD9ol4aEmvJSez/GonRfrrdQt36BlIpn44djTQ47WhfRAk1ofC
         0ZwYbK4q8ogp5Mv4hHIdpnedSg6wlq3yaVcEkidPesnv7SIor/KLW6AaDuzbSgq/B2b5
         b5Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915995; x=1798520795;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MBjUEcUK+HurygwJ6WdrLcjJcdqvUyaShbuPyDpWdu8=;
        b=Oegej0p9S+TJ/hKZhWjXqeuX79/6Yi1fHAJwDGl42Zguj6Wh6AZs83SQF2/YnbSasY
         7kIYRJiSR3ZveyTaPqI5DqUinsNtWN3qLQ1aRj9oqsJIGkUGs+aR/Iz3bC42b+kOlFXL
         ipLQjDfRUP6UPaZ43hyhb9CANns4dQ4Gvyqb+q1TfK5m4sSgCrmYr0GWwUokLIjm0kxW
         1dX/FuTya8yBmMKfpFamZ3x+69Qo90qkLjYYO5aDI/2CSASQES4ggGTQrtRTM2pGn1bD
         8PJXfMmAhxEFvkzihMdphW+BhdiJ87fx06hfrVFnXAUHTXAFQUFATIKGDXTO52nsCpzb
         s+jA==
X-Forwarded-Encrypted: i=1; AL+hErHHWV3ev7nEOXUiYgTte4HkZdkvkaCuNH3f8irHr99LrvJiajsebQkALczyc5PC2m7SkXKP@lists.linux.dev
X-Gm-Message-State: AB4q+uEnpL4vl6FbS0Y/3oYCbQkyjslI18rzWaIZjRDqlOK5ghW01fsR
	CXFOEElti6NX29vw+Zr60CJFjr2/ADoRrUREwltf55yeKwh3JYTvZI42
X-Gm-Gg: AZFdTZc/I9SN7b1Vq8S8ITowDc2cI1aDFPYk1EIy5/Ugbdbz6oqiPalGDmqrP4IfakX
	WtAc5C7+u6qGA+epAUTIvlsNE9Eq2mAI5FS0iHSMmspfsYNvduIAQWNJm+ZKSOPBuJpPM4rdOTa
	A3vwWoe8gtwHBRE1/LKfkPVij6+K4dGF61vAcq7sMIJdsEU0tEC096GFup0qaJz7prS0zHx9jUv
	youU148m3yFAM/6GytXa71ochsIoX1F0KF37isW0jJ3p5sgx7nVtQkrhv40myZw9aAWIsrJ7dzs
	RNxWClMZMpXnre05CwCe0kLggMqBCAfBSXM8UJLcVDkdzrOGIbgRn2/dFI1xQst/08CHdAEjCID
	0iQVj68vrhXtKbWj6k93fmGt8xwKw8YqpgnCqP4w7KTNI7wH3g9PyoUaJR/2Tq1shF6xecI0lF3
	+iukk69YIQFDBLg279sWhz59g7uVOowZZjOdtdpPcc2ACoLaYPh3vtirQ0Rc5kiTorrDcZjFXN9
	ilAY/83OxMYgSNArJEMCqrLDLcw4UYg75Y/WIH09wTWQXuvQEzIJq/Z3YZuOFTSvhEjcQjRKgZu
	lCihEhctAYmMXJmd11ykE3t3rdQlts3WV2YbYJ0eBb30iUpl2+FpddmYPiGKgM0OOLJvT3uREIx
	tJpAe
X-Received: by 2002:a05:6a00:99c:b0:8e0:196e:9c98 with SMTP id d2e1a72fcca58-8f274d9d6d5mr866111b3a.18.1797915994670;
        Mon, 21 Dec 2026 21:06:34 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm7051844b3a.7.2026.12.21.21.06.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:06:33 -0800 (PST)
Date: Tue, 22 Dec 2026 14:06:30 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Dandan Wu <dand_wu@163.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v4 12/16] ntfs: trace volume synchronization, shutdown
 and errors
Message-ID: <ayoFVmXLeQTHhbU9@hyunchul-PC01>
References: <20261221095207.2997647-1-dand_wu@163.com>
 <20261221095207.2997647-13-dand_wu@163.com>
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
In-Reply-To: <20261221095207.2997647-13-dand_wu@163.com>

Hi Dandan,  

 static struct workqueue_struct *ntfs_wq;
@@ -491,14 +492,16 @@ static int ntfs_write_volume_flags(struct ntfs_volume *vol,
 	flags &= ~(le16_to_cpu(clear_bits) & le16_to_cpu(VOLUME_FLAGS_MASK));
 	if (dirty_if_errors && NVolErrors(vol))
 		flags |= le16_to_cpu(VOLUME_IS_DIRTY);
 	ntfs_debug("Entering, old flags = 0x%x, new flags = 0x%x.",
 			le16_to_cpu(vol->vol_flags), flags);
 
-	if (le16_to_cpu(vol->vol_flags) == flags)
-		goto done;
+	if (le16_to_cpu(vol->vol_flags) == flags) {
+		mutex_unlock(&ni->mrec_lock);
+		return 0;
+	}
 
 	ctx = ntfs_attr_get_search_ctx(ni, NULL);
 	if (IS_ERR(ctx)) {
 		err = PTR_ERR(ctx);
 		ctx = NULL;
 		goto put_unm_err_out;
@@ -511,21 +514,23 @@ static int ntfs_write_volume_flags(struct ntfs_volume *vol,
 
 	vi = (struct volume_information *)((u8 *)ctx->attr +
 			le16_to_cpu(ctx->attr->data.resident.value_offset));
 	vol->vol_flags = vi->flags = cpu_to_le16(flags);
 	mark_mft_record_dirty(ctx->ntfs_ino);
 	ntfs_attr_put_search_ctx(ctx);
-done:
 	mutex_unlock(&ni->mrec_lock);
 	ntfs_debug("Done.");
-	return 0;
+	err = 0;
+	goto trace_out;
 put_unm_err_out:
 	if (ctx)
 		ntfs_attr_put_search_ctx(ctx);
 	mutex_unlock(&ni->mrec_lock);
 	ntfs_error(vol->sb, "Failed with error code %i.", -err);
+trace_out:
+	trace_ntfs_volume_flags(vol, set_bits, clear_bits, dirty_if_errors, err);

ntfs_sync_volume_dirty_state() always passes the same set_bits,
clear_bits arguments, but the resulting dirty bit depends on
NVolErrors(vol). As a result, setting and clearing VOLUME_IS_DIRTY can
produce the same output.

How about storing the old and new volume flags under ni->mrec_lock?

--
Thanks,
Hyunchul Lee
