Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520D9606A32C
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 18:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lEHRonLl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M8K897Ab
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mgHi6BxutEWZ+vXRKNTDwnv2Rgn3qIXZvhYqRTFbqD0=; b=lEHRonLl90Rc+I
	UO0H6nZr1y1F4T/aVoqIdJubdnquDJPuJAhMTZflw17k/OfPLII5PucOB68V3yOYW8hHI/hcef97N
	pVgARcQZ5CnGag/5/hm+p/x7wD4adqxa/27JzLQ4Ykc0hAsavLTcRL3+WbPhTmGgx8Y1/ZvWxp5sn
	dG2f0QTm0P3k5Y7FiuWOhunbvefU3h2BxketA29rMYM5XTrf1+f4ACQyn9CGyoDUaxxNgSueFgP36
	KfzBMAleF0Roy6glaF2HudX7pU44Vdsx9EUhHMq4d9y8RgIUciE5FpUjGmomINhuJzDIyYISVkZaO
	cbB5Vn+4fjVHVISn+Ljg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYMz-00000001DF7-0EQs;
	Fri, 04 Dec 2026 18:50:57 +0000
Received: from mail-dl1-x1233.google.com ([2607:f8b0:4864:20::1233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYMq-00000001DEP-12em
	for linux-mediatek@lists.infradead.org;
	Fri, 04 Dec 2026 18:50:55 +0000
Received: by mail-dl1-x1233.google.com with SMTP id a92af1059eb24-1b546061d58so2933641c88.1
        for <linux-mediatek@lists.infradead.org>; Fri, 04 Dec 2026 10:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410247; x=1797015047; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mgHi6BxutEWZ+vXRKNTDwnv2Rgn3qIXZvhYqRTFbqD0=;
        b=M8K897AbsxYBjIdx/y7t3YzirtIGCLXu3y5XtQASXtYvMAH/6f7jB0lQ2bxSY6SFzM
         uZxV0pmnnzUQ7YoDR2XYwu0u7+A+LeGie8dFQjL/ZRUnFDAUKD4fVbr+323JNaW3rBbD
         4gZ+FVU/bSUND4AIbvZ6+ELKxAYQ5WuMZiUMa4KugwECqcc/Aepet5NzPFr6ZMkes73a
         +PkdEYMOfPhdwdU3Ok/xgdCS/fKlMZ+mIhc9MAxO4cJEUZ/IbpRhcaLbBiOfXxhAWF8k
         fIsR/m9fPUA0xlXx1fh4lLh44QHD6swua9BOuWHjpALf7CBn7IEX2dqrBAvY863B+UqJ
         HCzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410247; x=1797015047;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mgHi6BxutEWZ+vXRKNTDwnv2Rgn3qIXZvhYqRTFbqD0=;
        b=tUxnVl2pgiMYX+BUZxHkp324+RkDCpgt5v1LXqd/kBjgBK+5wi0zV38P4HkVWHhV/a
         v4oODUekgwr39J+fZZVQf5D3c80UpHV+Q1iJzv+rJH9BJ82IiRdxzstiDr3Ethf41Y5r
         SdGXZk+2QgcisVU08eTvkTgAWhJsA4944g1jyeRTZ3OwClP1oFLv9+pAKuClBF1N2qWz
         GpqhNoR/6PUX9v8Jf376hJittw9l/2EQgPxhbcKKX0QxRFE3VgrexmG66t8wUqod6oD9
         jji6qlNRCTQNHQVtqt9EAKyGvSk0crPybvOM4aWDNG/soMJrZt1pkuMeuh5SJlZJbfyw
         gG6Q==
X-Forwarded-Encrypted: i=1; AL+hErHL0f9ZxpzH215HAINA1M7UvoCCC/F39LD9n21RSBG1W7ipLxzAYPOUBV1Fu0wYYCuMcqshy0htLuaxqgcLmQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z94a8+bCOPFDQwDK56YCsQMRI7JEnbbdb50jhLWXhLD0Xunfa8m
	XpHiAFnCU2f8GdJBExb4/YR7LLVacAFLnBE2lhAoHCIaopvGIsCXnMW3
X-Gm-Gg: AZFdTZd+7jVO8FN+ZhteXAJyxLloDeL/xSCPlKYb5fYAQQEroozzoeL+4TYsKCkEqoL
	3kh0Jmj/x4iO06mEzyIbLmo8CJNyuLJhBdtbtmosFF6uzZ0ImZ1ZE5nhyMx7aNJOBmTMKqKixo/
	QJZsIYx3woHbX36rT7RZmZt4n87PgOrd7aQ7C9cgT/NMGfs/03mZADDV5rBdTrWqPb/WFsTESgG
	XMO1q0hILUo0xZR/vqTVIDX9jcBpJXOP1POF0LZmmgizcAASu072WtqB64GID3Z1T6c9Fsvhi0X
	mUmUhF9wP/6UttMjAX/yRSBC2lLShvI7QtxsEkTrONJex9Q4NWsxwCyox0cGSNOr4lBpN++z2Ge
	SoBB0bfM6RAcn3oC5Cj2J7nZ8jQTYoVOwB4ikm5v4sOfWJYeEpmARnwQBx4n/oSQ+PNtEf/ZNP7
	t7jrIIBlY+5k5k3oI7DIEw6la9SrpaisvGDwmVz2Zs8VLFotT2tQRdaDqwVv2zcc3PnCq5BgZNh
	h7OmIk6/L7eoCkNXWSOSXnYryPVHZvvuWhBM9KsdWWc5fwx+UJ8FPwqq7jQDQbqwcwoxrik2kEy
	ES6Y4n3pWvTF6CgtlPj6yy9qVJjOfwXEy8npRHzoDef+9ORiBCfzWcKoQvIuOQ/eDsaSDqJo5g9
	r+NPXfNsIUtM1Sg==
X-Received: by 2002:a05:701a:ccdc:20b0:1b5:b1a2:9873 with SMTP id a92af1059eb24-1b5d7103e17mr2493863c88.25.1796410247220;
        Fri, 04 Dec 2026 10:50:47 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm9944981c88.8.2026.12.04.10.50.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:50:46 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-bluetooth@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] Bluetooth: btusb: mediatek: Use a PM reference when the firmware dumps
Date: Fri,  4 Dec 2026 10:50:17 -0800
Message-Id: <20261204185017.1687516-2-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204185017.1687516-1-praneethb2002@gmail.com>
References: <20261204185017.1687516-1-praneethb2002@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_105054_304562_57848D45 
X-CRM114-Status: GOOD (  23.52  )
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

btmtk_usb_recv_acl() calls usb_disable_autosuspend() for every firmware
dump packet (handle 0xfc6f), because a hung firmware can no longer
suspend. usb_disable_autosuspend() changes the autosuspend policy that
user space sets through power/control, and its kernel-doc says that the
caller must hold the udev device lock. btmtk_usb_recv_acl() runs in the
receive path, from URB completion, where that lock cannot be taken.

Keep the device awake with a runtime PM reference on the interface
instead, using the BTUSB_DUMP_AWAKE flag from the previous patch. btusb
now takes the reference on the first dump packet, in a small wrapper
around btmtk_usb_recv_acl(), and btusb_disconnect() drops it when the
device is unbound, for example after a USB reset. As before, the device
stays awake until then, but the user's autosuspend setting is left
alone. btusb is the only user of btmtk_usb_recv_acl().

The missing lock was found by a static check that turns the locking rule
in a function's comment into a Clang context-analysis requirement on its
callers.

Fixes: 0b10c8c84c0c ("Bluetooth: btusb: Record debug log for Mediatek Chip.")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by a compiler-based check, part of research at UCSB SecLab.
    The locking rule stated in the kernel-doc comment of the called function
    was turned into a Clang context-analysis requirement (__must_hold) on that
    function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
    caller. An LLM was used only to turn the comment into a machine-readable
    rule; the report itself comes from the compiler. The patch and changelog
    were drafted with Claude Opus 5.5. I reviewed the patch and take
    responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23,
    allmodconfig). Not runtime-tested; I do not have this hardware, and I
    have not observed the race myself.

 drivers/bluetooth/btmtk.c      |  6 +-----
 drivers/bluetooth/btusb_main.c | 19 ++++++++++++++++++-
 2 files changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/bluetooth/btmtk.c b/drivers/bluetooth/btmtk.c
index 1b3dab0d10bb..d868e7ba4745 100644
--- a/drivers/bluetooth/btmtk.c
+++ b/drivers/bluetooth/btmtk.c
@@ -1439,7 +1439,6 @@ EXPORT_SYMBOL_GPL(btmtk_usb_subsys_reset);
 
 int btmtk_usb_recv_acl(struct hci_dev *hdev, struct sk_buff *skb)
 {
-	struct btmtk_data *data = hci_get_priv(hdev);
 	u16 handle = le16_to_cpu(hci_acl_hdr(skb)->handle);
 
 	/* The handles below are vendor-reserved values MTK firmware uses to
@@ -1451,10 +1450,7 @@ int btmtk_usb_recv_acl(struct hci_dev *hdev, struct sk_buff *skb)
 	 */
 	switch (handle) {
 	case 0xfc6f:		/* Firmware dump from device */
-		/* When the firmware hangs, the device can no longer
-		 * suspend and thus disable auto-suspend.
-		 */
-		usb_disable_autosuspend(data->udev);
+		/* btusb keeps the device awake, see btusb_recv_acl_mtk() */
 
 		/* We need to forward the diagnostic packet to userspace daemon
 		 * for backward compatibility, so we have to clone the packet
diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 468415530e3e..088bea4bb594 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -3063,6 +3063,23 @@ static void btusb_mtk_release_iso_intf(struct hci_dev *hdev)
 	clear_bit(BTMTK_ISOPKT_OVER_INTR, &btmtk_data->flags);
 }
 
+static int btusb_recv_acl_mtk(struct hci_dev *hdev, struct sk_buff *skb)
+{
+	struct btusb_data *data = hci_get_drvdata(hdev);
+
+	/* When the firmware hangs, it sends a dump on handle 0xfc6f and the
+	 * device can no longer suspend. Keep it awake until it is reset and
+	 * rebound; btusb_disconnect() drops the reference. This runs in URB
+	 * completion context, so hold a PM reference rather than change the
+	 * autosuspend policy, which needs the device lock.
+	 */
+	if (le16_to_cpu(hci_acl_hdr(skb)->handle) == 0xfc6f &&
+	    !test_and_set_bit(BTUSB_DUMP_AWAKE, &data->flags))
+		usb_autopm_get_interface_no_resume(data->intf);
+
+	return btmtk_usb_recv_acl(hdev, skb);
+}
+
 static int btusb_mtk_disconnect(struct hci_dev *hdev)
 {
 	/* This function describes the specific additional steps taken by MediaTek
@@ -4628,7 +4645,7 @@ static int btusb_probe(struct usb_interface *intf,
 		hdev->send = btusb_send_frame_mtk;
 		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN);
 		hci_set_quirk(hdev, HCI_QUIRK_NON_PERSISTENT_SETUP);
-		data->recv_acl = btmtk_usb_recv_acl;
+		data->recv_acl = btusb_recv_acl_mtk;
 		data->recv_event = btmtk_recv_event;
 		data->suspend = btmtk_usb_suspend;
 		data->resume = btmtk_usb_resume;
-- 
2.25.1


