Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B86606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 09:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s5be1k/f;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DnxrMeoL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XWks1SmYbkcF2OGNi2kO+C9j6MW9R3iCkXB/B6LX20U=; b=s5be1k/fAKbZ0PWbecN+bKfSLA
	Z2JQtF7y2f0p7MFJzaa47D7zxhImDy32HKxzm90a9sZFA9sY978/DBk44cOyjTG9GtFd7OYwqT6QN
	+vNEM2SUJuNFs39aXxozmKtLDz9iq36609VVbRAl4dbcFrbNzi2rz98TSqlH5VNBaexUNyKzj8jBi
	k3nhihLmQsQhj5vLZ1XYHrajeYjdx/6dlkn8Dg2hHOWoktIobwQ/nu5n5feU/miv5KHj4jOslGv8K
	pFZl/Z1CEkPrQXfrCn874a2YDI9sOVHe+QhDlflfp3IMDX5d+H8o/t0o/kYEn7aP2TyQa+WpCTCa4
	n9CPrulw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZlh-00000007cc1-0Byb;
	Mon, 21 Dec 2026 09:33:21 +0000
Received: from mgamail.intel.com ([192.198.163.7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZle-00000007cb4-1jwa;
	Mon, 21 Dec 2026 09:33:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797845599; x=1829381599;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=XWks1SmYbkcF2OGNi2kO+C9j6MW9R3iCkXB/B6LX20U=;
  b=DnxrMeoLzuBmyn8AKpDZxn3Q8mBEnGvMePsAzHydq4VVddUMQRGqUbMQ
   HmohNUKTRJl0q0d9cmdKreIazSilugLA+gbhROSFvrIML265oMUws+AxX
   REOc0y3mQV5hG3Yeh+RNN2RVO+N+aZ/YonjpS+2kVH0vZ07+vzV4HBNAf
   dTOC7d2LG32YCAg2J8PtBRYn9XxJOlrQAmU4FAGBL7BxSS3YbGiiL3Qg/
   bBJctNDvEES55ZOR15d+f8VwecNqgA0n1ZLcS/88DPE2gfxxYCxgPqX8h
   7Tv88DOQfEKg5mv60rfjx+dE2IwBHnsftMWlFSitzNzCVgrAdJg5ZWfe2
   Q==;
X-CSE-ConnectionGUID: vwEQDPFFRJS5jGNV5ehXdA==
X-CSE-MsgGUID: IyJ7B6z4Qq+7bPCPSFEipA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6788356"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6788356"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 01:33:16 -0800
X-CSE-ConnectionGUID: IZcK0qauTdSkTUphcFaS8w==
X-CSE-MsgGUID: zncLMDGFSYajoPBBCdBSow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18936429"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.123])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 01:33:09 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id E0EDF1205E3;
	Mon, 21 Dec 2026 11:33:10 +0200 (EET)
Date: Mon, 21 Dec 2026 11:33:10 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Kyrie Wu <kyrie.wu@mediatek.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	Minghsiu Tsai <minghsiu.tsai@mediatek.com>,
	Houlong Wei <houlong.wei@mediatek.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sebastian Fricke <sebastian.fricke@collabora.com>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Haoxiang Li <lihaoxiang@isrc.iscas.ac.cn>,
	Qianfeng Rong <rongqianfeng@vivo.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Alexandre Courbot <acourbot@chromium.org>,
	Xiaoyong Lu <xiaoyong.lu@mediatek.com>,
	George Sun <george.sun@mediatek.com>,
	linux-remoteproc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org, llvm@lists.linux.dev,
	Mehdi Djait <mehdi.djait@linux.intel.com>
Subject: Re: [PATCH 30/34] media: mc: pin the request callback owner until
 release returns
Message-ID: <ayjyVov7NffAv6wG@kekkonen.localdomain>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
 <20261220100028.2627682-31-kyrie.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220100028.2627682-31-kyrie.wu@mediatek.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_013318_501743_4F580683 
X-CRM114-Status: GOOD (  29.50  )
X-Spam-Score: -5.1 (-----)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kyrie,

Thanks for the patch.

On Sun, Dec 20, 2026 at 06:00:24PM +0800, Kyrie Wu wrote:
> Media requests can outlive their media file and devnode registration. Pin
> the module owning the media devnode before entering a custom request
> allocator and retain that reference until the final request free callback
> returns.
> 
> Snapshot the owner under graph_mutex, reject an unregistered device or
> unloading module, and balance the reference on allocation and file
> descriptor failures. Save the owner locally before req_free can release the
> request memory.
> 
> Detach the media devnode under graph_mutex before unregistering it.
> Request allocation snapshots and pins the callback owner under the same
> lock, so it cannot look up the node while teardown releases it.

Pinning the driver module isn't enough here: you also need to make sure the
device's context struct stays around. Instead, I'd do this change as part
of the media device refcounting patches (or after them). Mehdi has been
working on this most recently (cc'd but don't expect a quick reply).

> 
> Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
> ---
>  drivers/media/mc/mc-device.c  |  9 ++++++---
>  drivers/media/mc/mc-request.c | 20 +++++++++++++++++++-
>  include/media/media-request.h |  2 ++
>  3 files changed, 27 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/mc/mc-device.c b/drivers/media/mc/mc-device.c
> index f8ea7cfe10b2..b3234e4226d3 100644
> --- a/drivers/media/mc/mc-device.c
> +++ b/drivers/media/mc/mc-device.c
> @@ -810,6 +810,7 @@ EXPORT_SYMBOL_GPL(media_device_unregister_entity_notify);
>  
>  void media_device_unregister(struct media_device *mdev)
>  {
> +	struct media_devnode *devnode;
>  	struct media_entity *entity;
>  	struct media_entity *next;
>  	struct media_interface *intf, *tmp_intf;
> @@ -849,15 +850,17 @@ void media_device_unregister(struct media_device *mdev)
>  		media_gobj_destroy(&intf->graph_obj);
>  	}
>  
> +	/* Stop request allocators from finding the node before releasing it. */
> +	devnode = mdev->devnode;
> +	mdev->devnode = NULL;
>  	mutex_unlock(&mdev->graph_mutex);
>  
>  	dev_dbg(mdev->dev, "Media device unregistered\n");
>  
>  	debugfs_remove_recursive(mdev->media_dir);
> -	device_remove_file(&mdev->devnode->dev, &dev_attr_model);
> -	media_devnode_unregister(mdev->devnode);
> +	device_remove_file(&devnode->dev, &dev_attr_model);
> +	media_devnode_unregister(devnode);
>  	/* devnode free is handled in media_devnode_*() */
> -	mdev->devnode = NULL;
>  }
>  EXPORT_SYMBOL_GPL(media_device_unregister);
>  
> diff --git a/drivers/media/mc/mc-request.c b/drivers/media/mc/mc-request.c
> index e1387f039780..6de613b8cfdd 100644
> --- a/drivers/media/mc/mc-request.c
> +++ b/drivers/media/mc/mc-request.c
> @@ -13,8 +13,10 @@
>  #include <linux/anon_inodes.h>
>  #include <linux/file.h>
>  #include <linux/refcount.h>
> +#include <linux/module.h>
>  
>  #include <media/media-device.h>
> +#include <media/media-devnode.h>
>  #include <media/media-request.h>
>  
>  static const char * const request_state[] = {
> @@ -63,6 +65,7 @@ static void media_request_release(struct kref *kref)
>  	struct media_request *req =
>  		container_of(kref, struct media_request, kref);
>  	struct media_device *mdev = req->mdev;
> +	struct module *owner = req->owner;
>  
>  	dev_dbg(mdev->dev, "request: release %s\n", req->debug_str);
>  
> @@ -76,6 +79,7 @@ static void media_request_release(struct kref *kref)
>  	else
>  		kfree(req);
>  	atomic_dec(&mdev->num_requests);
> +	module_put(owner);
>  }
>  
>  void media_request_put(struct media_request *req)
> @@ -289,19 +293,32 @@ EXPORT_SYMBOL_GPL(media_request_get_by_fd);
>  int media_request_alloc(struct media_device *mdev, int *alloc_fd)
>  {
>  	struct media_request *req;
> +	struct module *owner;
>  	int ret;
>  
>  	/* Either both are NULL or both are non-NULL */
>  	if (WARN_ON(!mdev->ops->req_alloc ^ !mdev->ops->req_free))
>  		return -ENOMEM;
>  
> +	/* Snapshot the callback owner before unregister clears the devnode. */
> +	mutex_lock(&mdev->graph_mutex);
> +	owner = mdev->devnode ? mdev->devnode->cdev.owner : NULL;
> +	if (!mdev->devnode || !try_module_get(owner)) {
> +		mutex_unlock(&mdev->graph_mutex);
> +		return -ENODEV;
> +	}
> +	mutex_unlock(&mdev->graph_mutex);
> +
>  	if (mdev->ops->req_alloc)
>  		req = mdev->ops->req_alloc(mdev);
>  	else
>  		req = kzalloc_obj(*req);
> -	if (!req)
> +	if (!req) {
> +		module_put(owner);
>  		return -ENOMEM;
> +	}
>  
> +	req->owner = owner;
>  	req->mdev = mdev;
>  	req->state = MEDIA_REQUEST_STATE_IDLE;
>  	req->num_incomplete_objects = 0;
> @@ -337,6 +354,7 @@ int media_request_alloc(struct media_device *mdev, int *alloc_fd)
>  		mdev->ops->req_free(req);
>  	else
>  		kfree(req);
> +	module_put(owner);
>  
>  	return ret;
>  }
> diff --git a/include/media/media-request.h b/include/media/media-request.h
> index 43ed18c11b51..12fba39f2d06 100644
> --- a/include/media/media-request.h
> +++ b/include/media/media-request.h
> @@ -49,6 +49,7 @@ struct media_request_object;
>  /**
>   * struct media_request - Media device request
>   * @mdev: Media device this request belongs to
> + * @owner: Module owning the request callbacks, pinned until release returns
>   * @kref: Reference count
>   * @debug_str: Prefix for debug messages (process name:fd)
>   * @state: The state of the request
> @@ -64,6 +65,7 @@ struct media_request_object;
>   */
>  struct media_request {
>  	struct media_device *mdev;
> +	struct module *owner;
>  	struct kref kref;
>  	char debug_str[TASK_COMM_LEN + 11];
>  	enum media_request_state state;

-- 
Kind regards,

Sakari Ailus

