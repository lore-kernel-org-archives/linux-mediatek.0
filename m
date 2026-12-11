Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70330606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0zCQB8YI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vsWzCLaQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NOYfLrpQIzKib1kElk0F690wisVros8DHU+zbCplj/Q=; b=0zCQB8YISc275WVGCgaDi05x0e
	1BJ1Xf/dbcAkGmdP0hay4zk1SewfUTsclw9y5eCAzAystCJKVqF+h6KsThDTso+Z7KBIvCZIj7yyz
	lJhehkavH07fa4xSknyxP7HRdWu4HbEH3rqeJ/zPtlImotyF+2QddgHUPJhCIlTVbuZHJxD+Fb/Rx
	MEMMUQN/D87qFQi/eQKoDY7tlFvoR5mCcHT1RuxVuTneUkmKojIpPA3LncupjG7k281Jvw/UeipNx
	7SzdFHPjlre1T2ehp5zi3wZr9DAzAefrh4w2z+pSH3T14f+mleoaDjyXKHM50/zmth+lFfeo9afIq
	aHbmLmGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbplk-0000000H2rj-0jjS;
	Fri, 11 Dec 2026 01:49:56 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbplh-0000000H2qi-2TNn
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:49:54 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-387486ad5abso719179eec.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953793; x=1797558593; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NOYfLrpQIzKib1kElk0F690wisVros8DHU+zbCplj/Q=;
        b=vsWzCLaQn5CrrYK3UNywcWuRE1FYxa/UxxAZH6QEiv7ISPAJn1fYP2025ZkNetPakf
         gYcwOnsIz+K6AKYC8vptuHAPJW/V/M3vWOh5ZSF32wt/UHhO1EYTsc6aRTeWFuMwQTf5
         dI2tAqoMtkLdh2e0yRDffWbMS8m8vsJmSVPoUijuDaoqM5oS6FVsOL2DQQq4q43sTHlF
         0svfeM2gT+qVRooY2yQG+u5UQYP+fA4W/AQfrwtxuSQrskxKVL6D4r7Soc1S48u5HuBg
         P2tIzDEzUAwSgK0zQjXgHvkbw7JECPmdIA4g8LAK2CMfWwP0U4y508RfoHPdONlZbT9z
         PI+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953793; x=1797558593;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NOYfLrpQIzKib1kElk0F690wisVros8DHU+zbCplj/Q=;
        b=gb0+M01oGoH+1BxcuByd7I79eQa8P+9fcvx3+xjkka69ekpTrYanOPU9+VDoSHJAMd
         4rF8TIfosu/9KC8i5roEsW6Wacd4nhcoEYH9Btpcbv1FxU5jVcHjkhAz8i8tmd8xd4es
         yIJPRJmxdXzi8vElmBGrK+ip3/tdlduEktvmVzyH4uCF09wdXlgy3RtxBxqb5qVTo9My
         iBMFVpXTzhQQodnUogedp+QWodzoTUjx1rpFDp52P4hLS7S/rdNHUOFv7mRqRhgClZsm
         sbRUth5ZdEEWHoufm3AopV9d0jz7mbQJ+wa0FjmU8bmN7AI6TwN6w+VVYCbqpdf3C1Zi
         bnDg==
X-Forwarded-Encrypted: i=1; AL+hErGQwXzJdFe7COExATyF+K9/JB3Rs1Y6sDpgqTCEVWiobqAp7ouGCM7SAKq9CXHrgDlxGGfLJ4BrhcLtZrXJkQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uESZhfB55cb0bCeNKHpMmU1W03toMypQOEZ0CRKOGUm0yDaQc1S
	jzItBeGTt1xTUXlJ0A68nzIzZbMdS8UKmfnrR5az39/LqcJIAKrCjq8e
X-Gm-Gg: AZFdTZek+HrBd6/TKct+I1VHL+5h4idelyTYyxWWDievRu+hbkDX/OxS9bse7fhLfOM
	hNL2tE7AuKDqWdfc6cookTTpb8QHwawge5jHloMrEaI0A/6c7RZ7Y0TQYuCuVH3pWj5iNaSPIXz
	M3lpk7OMJx8t2r9VKKqq8jz4uH/Nq3EKaj3VgnlpgJS1gQTyIxbYvFCur3Jxffp3GSb6w/+HKJ/
	5R00FGUv7vcjw95l9lxse8d292TSmyl7qUw4ZeLlWOkIFCGVWHJn0nr2MzVM1O/EwgVvBb3B/HQ
	aTNz/yqPLfWBznxkkEk1SdleM7RjjPOOHtYa9bvhGBpVrzzB+80g0JpxqHQW0hy08GczQGRmSss
	PW9kFxuvy4ri0LCibtqzlDqfs9aarRXk5HXLCdtyjZ0ZnvgaDMsZ88TsNGB19k4F9udKfLlg/Q2
	kctnkq2vH08axzjcefVTFcDcKmrEUY2slrTH/r4/P2IP8vtQEaLph8Z5RIm39g8ScVJbGC4uAp+
	Fmc6D6XBK4rAi2zO6kJrYC8bwJGOdB6e4Or9UZZm3gUgftxotO/WfmvBzOqhl8779YAYIgqeUWr
	xWP351+Lw20g743wmtPCHZGrQOAOwhmRV7qV
X-Received: by 2002:a05:7300:7fa3:b0:389:cc60:a569 with SMTP id 5a478bee46e88-389e34e188dmr986404eec.3.1796953792535;
        Thu, 10 Dec 2026 17:49:52 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460526sm808354eec.2.2026.12.10.17.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:52 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless 0/2] wifi: mt76: mt7996: fix HIF2 list locking and device refs
Date: Thu, 10 Dec 2026 17:49:45 -0800
Message-ID: <20261211014947.2958579-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_174953_626780_3617435D 
X-CRM114-Status: UNSURE (   4.83  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This 2-patch series fixes two HIF2 lifetime bugs in mt7996 PCI:

1. Protect HIF2 index allocation and hif_list removal under
   hif_lock.
2. Save the referenced HIF2 struct device pointer under hif_lock and
   balance put_device() across all probe error paths and remove.

Yanghan Ye (2):
  wifi: mt76: mt7996: synchronize HIF2 index and list removal
  wifi: mt76: mt7996: balance HIF2 device refs on probe/remove

 .../wireless/mediatek/mt76/mt7996/mt7996.h    |  1 +
 .../net/wireless/mediatek/mt76/mt7996/pci.c   | 36 +++++++++----------
 2 files changed, 19 insertions(+), 18 deletions(-)

-- 
2.43.0


