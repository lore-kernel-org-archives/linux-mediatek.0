Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EF4606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bG95sBFS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LiP2McWk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=clSmTHyQ6aHCbsxqOOGCLDyzVJ25nhHDCkeiHkcanUo=; b=bG95sBFSduuMEWJKyjg+QV+vR5
	NyGwiMRp5JLzSL5MEJHA0sCb42NLV1lEBNv/WvL5mr1Gjxh74hAEWaFn0kD06AO/sCwDg7zqUWXuk
	RdXstjB00aaSHWEnHDBFuwkTVqI7T+ImGJD7N1NTdVLY96NEDleu0hiJi70RyDZAeoEEWqoMeD+ae
	Ofk6WVUbtNzfD+IB2vUJktF7sptReK6L4SsqArrQxufkbtcZ0RleG4PJa5RcwGtJ3Dkd3Jsc6kYrB
	e8mQtP8U/UsJx2bV7PB36e7pIHvJDhgCT+fCQ71vWwV1UDfJkLeVHGTy8GU4nvDheUecJLSwQusL3
	FqDD/mpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbplw-0000000H2zP-1zmO;
	Fri, 11 Dec 2026 01:50:08 +0000
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbplt-0000000H2xn-2FnT
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:50:06 +0000
Received: by mail-dl1-x122f.google.com with SMTP id a92af1059eb24-1a3c08d6928so210327c88.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953805; x=1797558605; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=clSmTHyQ6aHCbsxqOOGCLDyzVJ25nhHDCkeiHkcanUo=;
        b=LiP2McWkDjP3eo7uNDavUINEasSYtY73KXnArdI57mhVmdT4PM1M8gnJg2kfz1dFnF
         rtrlD20GJuONdzviRu0euwBUx2tuHMfr501ElLeBlyrvNUhyylO2k9PCRIXypzu4V8kM
         0nx7V2tzSvFpqAnb5h1+8C/CMa7wk3I3QLdV0nELeAYmtirwJbi7BZi03+0Sy8/ARpXC
         yGWM+3TkSUqJT/EWxt4kSgRBqXcsMsSka0G020anl+a4LHJ/hj48ZY1SGdBy4O5kZaHX
         stq+cWlFs6jdW0p4TPIuAb/Sus9Xy/2dp5fU/2bIO/vKOM0DbUrt9HcV3+uLqBWncOIU
         o5wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953805; x=1797558605;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=clSmTHyQ6aHCbsxqOOGCLDyzVJ25nhHDCkeiHkcanUo=;
        b=aVPAoU4yaR0xtMyOsnN4VOeLe7HjlA15W2KA8slRrXBg1oiq8T2VHHoawT4pJHW+ta
         MS7KwrlL6lvau0JCrFzAL2cRq/2KEI/I/ci8I95+I9ZybrhT6G6zruYX7lfL//xHHRoC
         gLGtdWnIKTWS/HjrKudv4HoGHtbPznUxbPsaisQLRt+UbmyEm36LucRyoCYXFK5gY2O8
         E97aRVvJSj8MLjEJ/qa0sVOlm5/Pa3vs+KUL6lbL2Wwl2o7zJ7bYi/WSO0p7Vj7N9Yk1
         qKHg2GAMPMcuitmvUo1d3OOn2SFZ5BI7y7A83pw0zAqz7uSZUxKKGUOpqLMQlmzrwcS5
         4LqQ==
X-Forwarded-Encrypted: i=1; AL+hErGUmrnF0LE7o0leEROJVaxdOt4oowct5/qpgt4IccPTV+tnGafKnQQ0tUmsGzjVzEI/pzl68rKYhlpRBNEP6w==@lists.infradead.org
X-Gm-Message-State: APuU4Z807syRI5Rmx8BfjI5LhvDKycht+5BR3EaMffrSVGn/8DZiBfTT
	NAqLaDpZmZNsiqmEAGXveGqfsybJTqGHyYlzlsFmKN8/2ISyyYDsTvJy
X-Gm-Gg: AZFdTZfUyYTfd93QExD27uFqWNIBx0ZYo5Ndo8RS6EDPj68HO9OJm2r7vuuqqbbpqR/
	3bpMnNhneecX0hrqJuHMHutKr1mcVWvnFj9P+6QMNEGUq/L71AVE4wqF48OTkaaDDGu0jFr/QsA
	BsIkCBXFisNvOgoXa+rrLk1aj9pZRNr8D4yzCunSTMcodCEhJ/Y/p3LzB3V4PpOoHhSCKUk6sgh
	LUG/CR7xsDRch73zM6I0bBg6xBy+mHwSl2mmoyWEn4lTS5lkBUohfKVv075F2IMTrP6wQlggfwE
	on4ssSRT3VbdRZGplrUTthjJDaL8wu2gxoCWQHFEE3oYmec5bKczQQz6AYtk9FDY72HwyOAsU3d
	mxETsWiBzQnlbpdLE+oXYrPP+6Pn8ORQ1wta5nPRGvBrl5vFCuSBJIVTVNbqxrbm8eKWxr5EVnX
	DN0wqj8skPso5AFis9FaK8HCFdc2tb2kXfrM88+I81gkIM8zP9bCv+G9XRtA4WnxsFPBcV/Kaf3
	hyQ0K3kU2lFo8ZUqHg2G120hwh6twYwciRriRs0ClQJpsVs4GJx4+sw7rVOMpqHRYb7pB/QdddQ
	GdE8sAP10h0sHMG2dLbMdLCGvXPlyqNy5bOq
X-Received: by 2002:a05:701b:4306:10b0:1b3:b833:6565 with SMTP id a92af1059eb24-1b614e33126mr1051969c88.20.1796953804556;
        Thu, 10 Dec 2026 17:50:04 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c391sm364498c88.14.2026.12.10.17.50.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:04 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mt76: mt7996: cancel init_work in mt7996_unregister_device()
Date: Thu, 10 Dec 2026 17:49:58 -0800
Message-ID: <20261211014958.2958969-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175005_577748_6814B797 
X-CRM114-Status: UNSURE (   6.49  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7996_register_device() queues dev->init_work on mac80211's workqueue
and cancels it on its own error unwind path, but
mt7996_unregister_device() omits cancel_work_sync(&dev->init_work). A
still-running cold-init worker can therefore overlap PHY, thermal, and
hardware teardown when the device is removed shortly after probe.

Cancel dev->init_work synchronously in mt7996_unregister_device().

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7996/init.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/init.c b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
index 9632ceb..3f4ac5e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
@@ -1874,6 +1874,7 @@ void mt7996_unregister_device(struct mt7996_dev *dev)
 	cancel_work_sync(&dev->dump_work);
 	cancel_work_sync(&dev->wed_rro.work);
 	cancel_work_sync(&dev->reset_work);
+	cancel_work_sync(&dev->init_work);
 	cancel_work_sync(&dev->rc_work);
 	mt7996_unregister_phy(mt7996_phy3(dev));
 	mt7996_unregister_phy(mt7996_phy2(dev));
-- 
2.43.0


