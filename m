Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291F0606A682
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 10:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xs7q0hTP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPoC8nd1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RYcNth4jT8Ce1Q0ASJBKEacG2Wxgusxl5ru6nvJOYfQ=; b=Xs7q0hTPXrrJM43Ff5e1ntjHS5
	TNPWfZAeBKuWXBYHKegxiU+FWeQokOkVdOTUE943+aUaEYkn6u4RfDN+CSa2RYMAAUYC0wZJ8Henh
	u4lAFGNsMd4xqZsHB2OqG8wkAAOuZolg2oaE9OzjiMkzcsxYWoP5Ebio3SJjgiFJlKF0RY7HEcxt0
	c9Y9mwxY4goBX8mU9NLsHZW400PU/NOQMnDW6qqMlYZU2CjcsecfWSywbynLpwr8bLVcxc8HK2hCt
	AFMlENKO3wg9VLvx9hAtPbtGBbqcLhYovgnjshN9EXlDLmxrdrkm+O78INQdVKA9tsaifHiccBmpf
	5b+l3KAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xby4l-00000000SjL-3V1a;
	Fri, 11 Dec 2026 10:42:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xby4k-00000000Siw-1i2W;
	Fri, 11 Dec 2026 10:42:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 89F8D60CA0;
	Fri, 11 Dec 2026 10:42:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D441E1F0093B;
	Fri, 11 Dec 2026 10:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985725;
	bh=RYcNth4jT8Ce1Q0ASJBKEacG2Wxgusxl5ru6nvJOYfQ=;
	h=From:To:Cc:Subject:Date;
	b=nPoC8nd1+0mtERe0C6p9zEyLdOe3s6byR2nKMztJ/G9JQ7gd9LogI2c2oaGQqvTGU
	 908SBR7I/TsT2BAtygrAmRj4AF5T8AMPsdRVeN6dwTSZkHLjY/CyxZXDCZ4toiXfeo
	 NciaGEgRhuV91KmL66NtC2YwRuQCbM87+L+EYdyqJuER0C4awHGiCFjmGHfVGeajqh
	 KsPsVs6bqMClEKlJ/StqNMZOkQGjDSnEzSV2owcKTFhiTyn8nN9Lx2g+I7qwhbnGkM
	 ea/ohrN9SMzJ8EyxcCkNjxYVevuliTcveyGMMN6KOcN4cfKqvM872ZAfaGYtuiOUXX
	 +JyvMekA1Df0g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Aristo Chen <aristo.chen@canonical.com>,
	Gavin Liu <gavin.liu@mediatek.com>,
	Jens Wiklander <jenswi@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org,
	Rodrigo Zaiden <rodrigoffzz@gmail.com>,
	Sumit Garg <sumit.garg@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 00/10] tee: Fix validation, refcounting, and lifecycle issues
Date: Fri, 11 Dec 2026 10:40:29 +0000
Message-ID: <20261211104200.3403178-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

This series fixes ten input-validation, reference-counting, bounds, and
teardown lifecycle bugs across the TEE core and drivers.

Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
Cc: Aristo Chen <aristo.chen@canonical.com>
Cc: Gavin Liu <gavin.liu@mediatek.com>
Cc: Jens Wiklander <jenswi@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: op-tee@lists.trustedfirmware.org
Cc: Rodrigo Zaiden <rodrigoffzz@gmail.com>
Cc: Sumit Garg <sumit.garg@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>

Lee Jones (10):
  tee: qcomtee: Validate all parameters for TEE_OBJREF_NULL credentials
  tee: qcomtee: Release input objects rather than input buffers on error
  tee: qcomtee: Validate QTEE message buffer offsets and sizes
  tee: qcomtee: Defer tee_device_register() until probe initialisation
    completes
  tee: qcomtee: Release callback input object references on early invoke
    validation errors
  tee: optee: Initialise scan_bus_work in probe and cancel it on removal
  tee: optee: Serialise dynamic protmem pool teardown with
    refcount_dec_and_mutex_lock()
  tee: Reject zero or overflowing page_count in tee_shm_alloc_dma_mem()
  tee: optee: Preserve notification arriving concurrently with wait
    timeout
  tee: optee: Check tee_shm_get_va() errors in
    handle_rpc_func_rpmb_frames()

 drivers/tee/optee/core.c          |  4 +-
 drivers/tee/optee/ffa_abi.c       |  3 ++
 drivers/tee/optee/notif.c         |  3 ++
 drivers/tee/optee/optee_private.h |  1 +
 drivers/tee/optee/protmem.c       | 17 ++++----
 drivers/tee/optee/rpc.c           |  4 ++
 drivers/tee/optee/smc_abi.c       |  3 ++
 drivers/tee/qcomtee/call.c        | 19 +++++----
 drivers/tee/qcomtee/core.c        | 66 +++++++++++++++++++++++++------
 drivers/tee/tee_shm.c             | 15 ++++---
 10 files changed, 100 insertions(+), 35 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


