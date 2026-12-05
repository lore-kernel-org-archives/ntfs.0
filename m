Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796477899;
	b=GKrZb4pO/3qfyMDXIXWyNchfVOb27XdNH84khna9O7fiWUJcLM/XWVR6xHffiRwILh4o
	 cjnWIB4tsNXoJEf5yKRpWFYpvEZCZnUnyG3O6oYc8t+j3vi19wpie0Hq11GhX4b9FnXZd
	 usvmTv9CWsWyj+6N8B/wPw5yOaTnT7qMbye0WIw01nscbKgPNVYRyB5FU3XQsxl6m7WbJ
	 qDraIGbmtDJLd2h9wusOzzJ2+pSCjSOk3SHQ4pGZnILSlb4qgjkeymF6KlEx6Xh3k3Opf
	 Uz7kk4v64o4qMN+p7H6bvRV2aDYwBjX71SDCLoQD3aYCAiG8bb0Tb8SujIpa8l5FxqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796477899;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=R2aRqphO+4kijvSNyAeDR0pq62T7Rluxk67Ta12hSvU=;
	b=OMlnlYO5iL5VI4j+QYRtG9dN3gmc4/PttjC6IUV1ytgUUzFl5mQALtxSUPJdXmOcfPE+
	 n2A3Ga+pFG9yDmQk8DNDZIVnSXZsRTxJCuvqL1rtpD/SVJD3zjddb8VB++YcRJZlZv3k2
	 6T8LiVoocFt2YMh2p/Z37r2F/AFCb/Gnfi1Vlccibwe1y2nI9BYthqPsHjWYdz8ASLOUx
	 /6T0xaEoc+THdXQxh/SBiWW+3L5qQPDy7uv7xH3G/Dr1xvYkJhsohyIr3qc486IDo5Dx8
	 ONzlpkNLVLUiYSTztjURGTEerGrRo4AwdX+MNkvV83GaSG0Dh8BEpNIJGw/9d/WhBMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DOtFCfxj;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CDF606A333;
	Sat,  5 Dec 2026 13:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9CDF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DOtFCfxj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796477898; x=1828013898;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=R2aRqphO+4kijvSNyAeDR0pq62T7Rluxk67Ta12hSvU=;
  b=DOtFCfxjRYdMruQaik84/4N0tIqaWgb4qMDV0zGEhwlBeALtYQQWiDRi
   IALhW0C6JJpplcPVX4BKppCdDlisWbd5VVBMY0IoItk5vzkmnqtIy4lC7
   U+1Mtb2gxt9cWzHMUqALW7g4RLTk7AC1vF+pviFyrb4VllXqGcjIcZFw4
   mOmUd7RA3YIX4HKNfDX6OE6Zm8WPTbORilxEnZD/8yI5Ucft9ZY5I96Qa
   /OE7WtYssm+YDxU2XqF65Ux87t9vALf6d1yZHkXTUbMX5TLSkCRHgmQ8h
   sgFbBvt7WnBQlENpcrwBQF3tX8bpdmf2FjJUZhpVK2qrj5biUx9tkzy8K
   w==;
X-CSE-ConnectionGUID: EFSarRQ7SxWLb5zfqXSGuA==
X-CSE-MsgGUID: tr1wTLNqSdiTYFFw9HsyTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5350450"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5350450"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 05:38:17 -0800
X-CSE-ConnectionGUID: fEOv2vWLQ2ugvFBmzKO/lA==
X-CSE-MsgGUID: o5LKeIIoT5m0kpmDGo4DjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5766846"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 05 Dec 2026 05:38:15 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZpxs-00000001mLh-1UQY;
	Sat, 05 Dec 2026 13:38:12 +0000
Date: Sat, 5 Dec 2026 21:38:01 +0800
From: kernel test robot <lkp@intel.com>
To: Hongling Zeng <zenghongling@kylinos.cn>, linkinjeon@kernel.org,
	hyc.lee@gmail.com, liubaolin12138@163.com
Cc: oe-kbuild-all@lists.linux.dev, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Hongling Zeng <zenghongling@kylinos.cn>, stable@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v6 2/6] ntfs: roll back the size update when the
 attribute lookup fails
Message-ID: <20261205213335.QXttRKO7-lkp@intel.com>
References: <20261202054112.1138977-3-zenghongling@kylinos.cn>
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
In-Reply-To: <20261202054112.1138977-3-zenghongling@kylinos.cn>

Hi Hongling,

kernel test robot noticed the following build errors:

[auto build test ERROR on next-20261130]
[also build test ERROR on v7.4-rc5]
[cannot apply to brauner-vfs/vfs.all linus/master v7.4-rc5 v7.4-rc4 v7.4-rc3]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Hongling-Zeng/ntfs-mark-the-record-dirtied-by-a-resident-write-in-iomap_end/20261202-134107
base:   next-20261130
patch link:    https://lore.kernel.org/r/20261202054112.1138977-3-zenghongling%40kylinos.cn
patch subject: [PATCH v6 2/6] ntfs: roll back the size update when the attribute lookup fails
config: sh-allyesconfig (https://download.01.org/0day-ci/archive/20261205/20261205213335.QXttRKO7-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205213335.QXttRKO7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205213335.QXttRKO7-lkp@intel.com/

All errors (new ones prefixed by >>):

   fs/ntfs/inode.c: In function 'ntfs_inode_rollback_enlarge':
>> fs/ntfs/inode.c:4173:40: error: implicit declaration of function 'ntfs_attr_set_data_size' [-Wimplicit-function-declaration]
    4173 |                         rollback_err = ntfs_attr_set_data_size(ni,
         |                                        ^~~~~~~~~~~~~~~~~~~~~~~


vim +/ntfs_attr_set_data_size +4173 fs/ntfs/inode.c

  4146	
  4147	/* Undo the deferred size update like ntfs_write_rollback() does. */
  4148	static void ntfs_inode_rollback_enlarge(struct inode *vi,
  4149			struct ntfs_inode *mrec_ni, s64 new_data_size,
  4150			s64 old_data_size, s64 old_alloc_size)
  4151	{
  4152		struct ntfs_inode *ni = NTFS_I(vi);
  4153		bool stream = ntfs_inode_is_named_stream(ni);
  4154		unsigned long flags;
  4155		s64 current_data_size;
  4156		int rollback_err = 0;
  4157	
  4158		if (stream)
  4159			truncate_setsize(vi, old_data_size);
  4160	
  4161		mutex_lock(&mrec_ni->mrec_lock);
  4162		read_lock_irqsave(&ni->size_lock, flags);
  4163		current_data_size = ni->data_size;
  4164		read_unlock_irqrestore(&ni->size_lock, flags);
  4165		if (current_data_size == new_data_size) {
  4166			/* Free only what the write allocated. */
  4167			s64 keep = max(old_data_size, old_alloc_size);
  4168	
  4169			if (ni->allocated_size > keep)
  4170				rollback_err = __ntfs_attr_truncate_vfs(ni, keep,
  4171						keep);
  4172			if (!rollback_err && ni->data_size != old_data_size)
> 4173				rollback_err = ntfs_attr_set_data_size(ni,
  4174						old_data_size);
  4175		}
  4176		mutex_unlock(&mrec_ni->mrec_lock);
  4177		if (rollback_err) {
  4178			/* The sizes may be inconsistent now. */
  4179			read_lock_irqsave(&ni->size_lock, flags);
  4180			current_data_size = ni->data_size;
  4181			read_unlock_irqrestore(&ni->size_lock, flags);
  4182			i_size_write(vi, current_data_size);
  4183			NVolSetErrors(ni->vol);
  4184			ntfs_error(vi->i_sb, "Failed to roll back the size update: %d",
  4185					rollback_err);
  4186		} else if (current_data_size != new_data_size) {
  4187			/* A concurrent write took over the extension. */
  4188			i_size_write(vi, current_data_size);
  4189		} else if (!stream) {
  4190			/* No folio was dropped. */
  4191			i_size_write(vi, old_data_size);
  4192		}
  4193	}
  4194	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
